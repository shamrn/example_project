import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_answer_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_answer_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireSendAnswerUseCase {
  const QuestionnaireSendAnswerUseCase({
    required QuestionnaireAnswerRepository answerRepository,
  }) : _answerRepository = answerRepository;

  final QuestionnaireAnswerRepository _answerRepository;

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> sendAnswer({
    required int userId,
    required QuestionnaireAnswerEntity answer,
  }) {
    return _answerRepository.sendAnswer(userId: userId, answer: answer);
  }
}
