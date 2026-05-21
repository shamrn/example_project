import 'dart:async';

import 'package:example_project/common/bloc/base_cubit_with_effects.dart';
import 'package:example_project/features/common/helpers/debounce_helper.dart';
import 'package:example_project/features/main/common/arguments/questionnaire_page_arguments.dart';
import 'package:example_project/features/main/common/domain/repositories/questionnaire_local_session_repository.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_answer_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_type.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/use_cases/questionnaire_get_dynamic_options_use_case.dart';
import 'package:example_project/features/main/questionnaire/domain/use_cases/questionnaire_restart_use_case.dart';
import 'package:example_project/features/main/questionnaire/domain/use_cases/questionnaire_send_answer_use_case.dart';
import 'package:example_project/features/main/questionnaire/domain/use_cases/questionnaire_skip_question_use_case.dart';
import 'package:example_project/features/main/questionnaire/domain/use_cases/questionnaire_start_or_resume_use_case.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_effect.dart';
import 'package:example_project/features/main/questionnaire/presentation/bloc/questionnaire_state.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_dynamic_option_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_progress_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_question_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_submit_action.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireCubit
    extends BaseCubitWithEffects<QuestionnaireState, QuestionnaireEffect> {
  QuestionnaireCubit({
    required QuestionnaireStartOrResumeUseCase startOrResumeUseCase,
    required QuestionnaireRestartUseCase restartUseCase,
    required QuestionnaireSendAnswerUseCase sendAnswerUseCase,
    required QuestionnaireSkipQuestionUseCase skipQuestionUseCase,
    required QuestionnaireGetDynamicOptionsUseCase dynamicOptionsUseCase,
    required QuestionnaireLocalSessionRepository localSessionRepository,
    @factoryParam QuestionnairePageArguments? arguments,
  }) : _arguments = arguments ?? const QuestionnairePageArguments(),
       _startOrResumeUseCase = startOrResumeUseCase,
       _restartUseCase = restartUseCase,
       _sendAnswerUseCase = sendAnswerUseCase,
       _skipQuestionUseCase = skipQuestionUseCase,
       _dynamicOptionsUseCase = dynamicOptionsUseCase,
       _localSessionRepository = localSessionRepository,
       super(const QuestionnaireState());

  final QuestionnairePageArguments _arguments;
  final QuestionnaireStartOrResumeUseCase _startOrResumeUseCase;
  final QuestionnaireRestartUseCase _restartUseCase;
  final QuestionnaireSendAnswerUseCase _sendAnswerUseCase;
  final QuestionnaireSkipQuestionUseCase _skipQuestionUseCase;
  final QuestionnaireGetDynamicOptionsUseCase _dynamicOptionsUseCase;
  final QuestionnaireLocalSessionRepository _localSessionRepository;

  final _dynamicOptionsDebouncer = DebounceHelper(
    const Duration(milliseconds: 450),
  );

  static const _externalIdPrefix = 'uid:flutter-test-user';

  @override
  Future<void> onInit() async {
    if (_arguments.forceRestart) {
      await restart();
      return;
    }

    await startOrResume();
  }

  @override
  Future<void> close() {
    _dynamicOptionsDebouncer.dispose();

    return super.close();
  }

  Future<void> startOrResume() async {
    _emitLoadingState();

    final externalId = _localSessionRepository.getExternalId();
    final result = await _startOrResumeUseCase.startOrResume(
      externalId ?? _externalIdPrefix,
    );

    result.fold(_onErrors, _onSessionLoaded);
  }

  Future<void> retry() async {
    await startOrResume();
  }

  Future<void> restart() async {
    _emitLoadingState();

    final result = await _restartUseCase.restart(_buildRestartExternalId());

    result.fold(_onErrors, _onSessionLoaded);
  }

  void openResult() {
    final userId = state.userId;

    if (userId == null) return;

    emitEffect(QuestionnaireEffect.openResult(userId));
  }

  void selectSingleOption(int optionId) {
    if (state.isSubmitLoading) return;

    safeEmit(
      state.copyWith(
        selectedOptionIds: [optionId],
        selectedDynamicOption: null,
      ),
    );
  }

  void toggleMultipleOption(int optionId) {
    if (state.isSubmitLoading) return;

    final selectedOptionIds = List<int>.from(state.selectedOptionIds);

    if (selectedOptionIds.contains(optionId)) {
      selectedOptionIds.remove(optionId);
    } else {
      selectedOptionIds.add(optionId);
    }

    safeEmit(
      state.copyWith(
        selectedOptionIds: selectedOptionIds,
        selectedDynamicOption: null,
      ),
    );
  }

  void selectDynamicOption(QuestionnaireDynamicOptionUi option) {
    if (state.isSubmitLoading) return;

    safeEmit(
      state.copyWith(selectedDynamicOption: option, selectedOptionIds: []),
    );
  }

  void searchDynamicOptions(String query) {
    if (state.isSubmitLoading) return;

    safeEmit(state.copyWith(dynamicOptionsQuery: query));

    _dynamicOptionsDebouncer.run(() {
      unawaited(_loadDynamicOptions(query));
    });
  }

  Future<void> sendAnswer() async {
    if (state.isSubmitLoading) return;

    final userId = state.userId;
    final question = state.question;

    if (userId == null || question == null) return;

    final answer = _buildAnswer(question);

    if (answer == null) {
      emitEffect(const QuestionnaireEffect.requiredQuestion());
      return;
    }

    safeEmit(state.copyWith(submitAction: QuestionnaireSubmitAction.answer));

    final result = await _sendAnswerUseCase.sendAnswer(
      userId: userId,
      answer: answer,
    );

    result.fold(_onSubmitErrors, _onSessionLoaded);
  }

  Future<void> skipQuestion() async {
    if (state.isSubmitLoading) return;

    final userId = state.userId;
    final question = state.question;

    if (userId == null || question == null) return;

    safeEmit(state.copyWith(submitAction: QuestionnaireSubmitAction.skip));

    final result = await _skipQuestionUseCase.skipQuestion(
      userId: userId,
      questionId: question.id,
    );

    result.fold(_onSubmitErrors, _onSessionLoaded);
  }

  void _emitLoadingState() {
    safeEmit(
      state.copyWith(
        isLoading: true,
        isEmpty: false,
        isCompleted: false,
        submitAction: null,
        selectedOptionIds: [],
        selectedDynamicOption: null,
        dynamicOptions: [],
        dynamicOptionsQuery: null,
        question: null,
        progress: null,
      ),
    );
  }

  String _buildRestartExternalId() {
    return '$_externalIdPrefix-${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> _loadDynamicOptions(String query) async {
    if (state.isSubmitLoading) return;

    final userId = state.userId;
    final question = state.question;
    final preparedQuery = query.trim();

    if (userId == null || question == null || preparedQuery.isEmpty) {
      safeEmit(
        state.copyWith(
          isDynamicOptionsLoading: false,
          dynamicOptions: [],
          selectedDynamicOption: null,
        ),
      );
      return;
    }

    safeEmit(state.copyWith(isDynamicOptionsLoading: true));

    final result = await _dynamicOptionsUseCase.getOptions(
      userId: userId,
      questionId: question.id,
      query: preparedQuery,
    );

    if (state.dynamicOptionsQuery?.trim() != preparedQuery) return;

    result.fold(
      (_) {
        safeEmit(
          state.copyWith(
            isDynamicOptionsLoading: false,
            dynamicOptions: [],
            selectedDynamicOption: null,
          ),
        );
      },
      (options) {
        safeEmit(
          state.copyWith(
            isDynamicOptionsLoading: false,
            dynamicOptions: options
                .map(QuestionnaireDynamicOptionUi.fromEntity)
                .toList(),
          ),
        );
      },
    );
  }

  QuestionnaireAnswerEntity? _buildAnswer(QuestionnaireQuestionUi question) {
    return switch (question.type) {
      QuestionnaireQuestionType.singleChoice =>
        state.selectedOptionIds.isEmpty
            ? null
            : QuestionnaireAnswerEntity.singleChoice(
                questionId: question.id,
                optionId: state.selectedOptionIds.first,
              ),
      QuestionnaireQuestionType.multipleChoice =>
        state.selectedOptionIds.isEmpty
            ? null
            : QuestionnaireAnswerEntity.multipleChoice(
                questionId: question.id,
                optionIds: state.selectedOptionIds,
              ),
      QuestionnaireQuestionType.dynamicOptions =>
        state.selectedDynamicOption == null
            ? null
            : QuestionnaireAnswerEntity.dynamicOption(
                questionId: question.id,
                selectedValue: state.selectedDynamicOption!.toEntity(),
              ),
    };
  }

  void _onSubmitErrors(QuestionnaireErrors errors) {
    if (errors.isRequiredQuestionError) {
      emitEffect(const QuestionnaireEffect.requiredQuestion());
      safeEmit(state.copyWith(submitAction: null));

      return;
    }

    _emitErrorsEffects(errors);
    safeEmit(state.copyWith(submitAction: null));
  }

  void _onErrors(QuestionnaireErrors errors) {
    _emitErrorsEffects(errors);

    safeEmit(
      state.copyWith(
        isLoading: false,
        submitAction: null,
        isDynamicOptionsLoading: false,
        isEmpty: errors.isEmptyError,
      ),
    );
  }

  void _onSessionLoaded(QuestionnaireSessionEntity entity) {
    safeEmit(
      state.copyWith(
        isLoading: false,
        submitAction: null,
        isDynamicOptionsLoading: false,
        isEmpty: false,
        isCompleted: entity.isCompleted,
        userId: entity.userId,
        progress: QuestionnaireProgressUi.fromEntity(entity.progress),
        question: entity.question == null
            ? null
            : QuestionnaireQuestionUi.fromEntity(entity.question!),
        selectedOptionIds: [],
        selectedDynamicOption: null,
        dynamicOptions: [],
        dynamicOptionsQuery: null,
      ),
    );
  }

  void _emitErrorsEffects(QuestionnaireErrors errors) {
    if (errors.isNoInternetError) {
      emitEffect(const QuestionnaireEffect.noInternetError());
      return;
    }

    if (errors.isRequiredQuestionError) {
      emitEffect(const QuestionnaireEffect.requiredQuestion());
      return;
    }

    if (errors.isServerError || errors.isEmptyError) {
      emitEffect(QuestionnaireEffect.serverError(errors.serverMessage));
      return;
    }

    if (errors.isUnknownError) {
      emitEffect(const QuestionnaireEffect.unknownError());
    }
  }
}
