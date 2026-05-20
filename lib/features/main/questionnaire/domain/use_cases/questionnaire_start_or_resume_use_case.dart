import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_session_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireStartOrResumeUseCase {
  const QuestionnaireStartOrResumeUseCase({
    required QuestionnaireSessionRepository sessionRepository,
  }) : _sessionRepository = sessionRepository;

  final QuestionnaireSessionRepository _sessionRepository;

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> startOrResume(
    String externalId,
  ) {
    return _sessionRepository.startOrResume(externalId);
  }
}
