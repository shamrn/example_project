import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_answer_entity.freezed.dart';

@freezed
sealed class QuestionnaireAnswerEntity with _$QuestionnaireAnswerEntity {
  const factory QuestionnaireAnswerEntity.singleChoice({
    required int questionId,
    required int optionId,
  }) = QuestionnaireSingleChoiceAnswerEntity;

  const factory QuestionnaireAnswerEntity.multipleChoice({
    required int questionId,
    required List<int> optionIds,
  }) = QuestionnaireMultipleChoiceAnswerEntity;

  const factory QuestionnaireAnswerEntity.dynamicOption({
    required int questionId,
    required QuestionnaireDynamicOptionEntity selectedValue,
  }) = QuestionnaireDynamicOptionAnswerEntity;
}
