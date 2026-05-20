import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';

abstract interface class QuestionnaireDynamicOptionsRepository {
  Future<Result<QuestionnaireErrors, List<QuestionnaireDynamicOptionEntity>>>
  getOptions({
    required int userId,
    required int questionId,
    required String query,
  });
}
