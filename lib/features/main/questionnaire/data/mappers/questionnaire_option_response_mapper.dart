import 'package:example_project/features/main/questionnaire/data/models/questionnaire_option_response.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_option_entity.dart';

extension QuestionnaireOptionResponseMapper on QuestionnaireOptionResponse {
  QuestionnaireOptionEntity toEntity() =>
      QuestionnaireOptionEntity(id: id, code: code, label: label);
}
