import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_session_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireRestartUseCase {
  const QuestionnaireRestartUseCase({
    required QuestionnaireSessionRepository sessionRepository,
  }) : _sessionRepository = sessionRepository;

  final QuestionnaireSessionRepository _sessionRepository;

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> restart(
    String externalId,
  ) {
    return _sessionRepository.restart(externalId);
  }
}
