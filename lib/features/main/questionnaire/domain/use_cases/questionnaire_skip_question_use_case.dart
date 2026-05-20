import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_answer_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireSkipQuestionUseCase {
  const QuestionnaireSkipQuestionUseCase({
    required QuestionnaireAnswerRepository answerRepository,
  }) : _answerRepository = answerRepository;

  final QuestionnaireAnswerRepository _answerRepository;

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> skipQuestion({
    required int userId,
    required int questionId,
  }) {
    return _answerRepository.skipQuestion(
      userId: userId,
      questionId: questionId,
    );
  }
}
