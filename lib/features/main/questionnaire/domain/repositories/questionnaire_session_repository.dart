import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';

abstract interface class QuestionnaireSessionRepository {
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> startOrResume(
    String externalId,
  );

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> restart(
    String externalId,
  );

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> getSession(
    int userId,
  );

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>>
  getNextQuestion(int userId);
}
