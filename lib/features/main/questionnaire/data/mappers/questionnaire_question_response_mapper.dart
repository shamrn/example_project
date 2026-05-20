import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_option_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_question_type_data_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_question_response.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_entity.dart';

extension QuestionnaireQuestionResponseMapper on QuestionnaireQuestionResponse {
  QuestionnaireQuestionEntity toEntity() => QuestionnaireQuestionEntity(
    id: id,
    title: title,
    helpText: helpText,
    type: questionType.toDomain(),
    options: options.map((option) => option.toEntity()).toList(),
  );
}
