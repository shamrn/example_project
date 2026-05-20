import 'package:example_project/features/main/questionnaire/data/models/questionnaire_dynamic_option_response.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';

extension QuestionnaireDynamicOptionResponseMapper
    on QuestionnaireDynamicOptionResponse {
  QuestionnaireDynamicOptionEntity toEntity() =>
      QuestionnaireDynamicOptionEntity(
        sourceType: sourceType,
        code: code,
        label: label,
        payload: payload,
      );
}
