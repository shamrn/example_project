import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_dynamic_option_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_progress_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_question_ui.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_submit_action.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_state.freezed.dart';

@freezed
abstract class QuestionnaireState with _$QuestionnaireState {
  const factory QuestionnaireState({
    @Default(true) bool isLoading,
    @Default(false) bool isDynamicOptionsLoading,
    @Default(false) bool isEmpty,
    @Default(false) bool isCompleted,
    @Default([]) List<int> selectedOptionIds,
    @Default([]) List<QuestionnaireDynamicOptionUi> dynamicOptions,
    QuestionnaireSubmitAction? submitAction,
    int? userId,
    QuestionnaireProgressUi? progress,
    QuestionnaireQuestionUi? question,
    QuestionnaireDynamicOptionUi? selectedDynamicOption,
    String? dynamicOptionsQuery,
  }) = _QuestionnaireState;

  const QuestionnaireState._();

  bool get isSubmitLoading => submitAction != null;

  bool get isAnswerSubmitLoading =>
      submitAction == QuestionnaireSubmitAction.answer;

  bool get isSkipSubmitLoading =>
      submitAction == QuestionnaireSubmitAction.skip;

  bool get isAnswerSelected =>
      selectedOptionIds.isNotEmpty || selectedDynamicOption != null;
}
