import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_progress_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_question_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_session_response.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';

extension QuestionnaireSessionResponseMapper on QuestionnaireSessionResponse {
  QuestionnaireSessionEntity toEntity() => QuestionnaireSessionEntity(
    userId: user.id,
    progress: stats.toEntity(),
    question: nextQuestion?.toEntity(),
  );
}
