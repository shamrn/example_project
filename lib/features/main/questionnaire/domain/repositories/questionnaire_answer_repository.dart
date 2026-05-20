import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_answer_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';

abstract interface class QuestionnaireAnswerRepository {
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> sendAnswer({
    required int userId,
    required QuestionnaireAnswerEntity answer,
  });

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> skipQuestion({
    required int userId,
    required int questionId,
  });
}
