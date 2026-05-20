import 'package:example_project/features/main/questionnaire/data/models/questionnaire_question_type_data.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_type.dart';

extension QuestionnaireQuestionTypeDataMapper on QuestionnaireQuestionTypeData {
  QuestionnaireQuestionType toDomain() => switch (this) {
    QuestionnaireQuestionTypeData.singleChoice =>
      QuestionnaireQuestionType.singleChoice,
    QuestionnaireQuestionTypeData.multipleChoice =>
      QuestionnaireQuestionType.multipleChoice,
    QuestionnaireQuestionTypeData.dynamicOptions ||
    QuestionnaireQuestionTypeData.searchSelect =>
      QuestionnaireQuestionType.dynamicOptions,
  };
}
