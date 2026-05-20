import 'package:example_project/features/main/questionnaire/data/models/questionnaire_answer_request.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_selected_value_request.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_answer_entity.dart';

extension QuestionnaireAnswerRequestMapper on QuestionnaireAnswerEntity {
  QuestionnaireAnswerRequest toRequest() => switch (this) {
    QuestionnaireSingleChoiceAnswerEntity(:final questionId, :final optionId) =>
      QuestionnaireAnswerRequest(questionId: questionId, optionId: optionId),
    QuestionnaireMultipleChoiceAnswerEntity(
      :final questionId,
      :final optionIds,
    ) =>
      QuestionnaireAnswerRequest(questionId: questionId, optionIds: optionIds),
    QuestionnaireDynamicOptionAnswerEntity(
      :final questionId,
      :final selectedValue,
    ) =>
      QuestionnaireAnswerRequest(
        questionId: questionId,
        selectedValue: QuestionnaireSelectedValueRequest(
          sourceType: selectedValue.sourceType,
          code: selectedValue.code,
          label: selectedValue.label,
          payload: selectedValue.payload,
        ),
      ),
  };
}
