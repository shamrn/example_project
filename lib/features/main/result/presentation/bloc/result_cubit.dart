import 'dart:async';

import 'package:example_project/common/bloc/base_cubit_with_effects.dart';
import 'package:example_project/features/main/common/arguments/result_page_arguments.dart';
import 'package:example_project/features/main/common/domain/repositories/questionnaire_local_session_repository.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/domain/use_cases/result_get_use_case.dart';
import 'package:example_project/features/main/result/domain/use_cases/result_mark_viewed_use_case.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_effect.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_state.dart';
import 'package:example_project/features/main/result/presentation/models/result_recommendation_ui.dart';
import 'package:example_project/features/main/result/presentation/models/result_refusal_ui.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultCubit extends BaseCubitWithEffects<ResultState, ResultEffect> {
  ResultCubit({
    @factoryParam required ResultPageArguments arguments,
    required ResultGetUseCase getUseCase,
    required ResultMarkViewedUseCase markViewedUseCase,
    required QuestionnaireLocalSessionRepository sessionLocalRepository,
  }) : _arguments = arguments,
       _getUseCase = getUseCase,
       _markViewedUseCase = markViewedUseCase,
       _sessionLocalRepository = sessionLocalRepository,
       super(const ResultState());

  final ResultPageArguments _arguments;
  final ResultGetUseCase _getUseCase;
  final ResultMarkViewedUseCase _markViewedUseCase;
  final QuestionnaireLocalSessionRepository _sessionLocalRepository;

  @override
  Future<void> onInit() async {
    await load();
  }

  Future<void> load() async {
    safeEmit(
      state.copyWith(
        isLoading: true,
        isEmpty: false,
        mainRecommendation: null,
        refusal: null,
        alternatives: [],
        errors: null,
      ),
    );

    final result = await _getUseCase.getResult(userId: _arguments.userId);

    result.fold(_onErrors, _onResult);
  }

  Future<void> restartQuestionnaire() async {
    await _sessionLocalRepository.clearSession();

    emitEffect(const ResultEffect.restartQuestionnaire());
  }

  void _onErrors(ResultErrors errors) {
    safeEmit(
      state.copyWith(
        isLoading: false,
        isEmpty: errors.isEmptyError,
        errors: errors,
      ),
    );

    if (errors.isEmptyError) return;

    if (errors.isNoInternetError) {
      emitEffect(const ResultEffect.noInternetError());
      return;
    }

    if (errors.isServerError) {
      emitEffect(ResultEffect.serverError(errors.serverMessage));
      return;
    }

    if (errors.isUnknownError) {
      emitEffect(const ResultEffect.unknownError());
    }
  }

  void _onResult(ResultCompatibilityEntity compatibility) {
    final mainRecommendation = ResultRecommendationUi.fromMainOrNull(
      compatibility,
    );

    if (mainRecommendation == null) {
      _onRefusalResult(compatibility);
      return;
    }

    final alternatives = compatibility.suggestions
        .where((suggestion) => suggestion.breedId != null)
        .map(ResultRecommendationUi.fromSuggestion)
        .toList();

    safeEmit(
      state.copyWith(
        isLoading: false,
        isEmpty: false,
        mainRecommendation: mainRecommendation,
        refusal: null,
        alternatives: alternatives,
        errors: null,
      ),
    );

    unawaited(
      _markViewedUseCase.markViewed(
        userId: _arguments.userId,
        breedId: mainRecommendation.breedId,
        suggestionRank: null,
      ),
    );
  }

  void _onRefusalResult(ResultCompatibilityEntity compatibility) {
    final refusal = ResultRefusalUi.fromEntity(compatibility);

    if (!refusal.isValid) {
      safeEmit(
        state.copyWith(
          isLoading: false,
          isEmpty: true,
          mainRecommendation: null,
          refusal: null,
          alternatives: [],
          errors: const ResultErrors(isEmptyError: true),
        ),
      );
      return;
    }

    safeEmit(
      state.copyWith(
        isLoading: false,
        isEmpty: false,
        mainRecommendation: null,
        refusal: refusal,
        alternatives: [],
        errors: null,
      ),
    );
  }
}
