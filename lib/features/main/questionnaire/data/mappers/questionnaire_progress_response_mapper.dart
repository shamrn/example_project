import 'package:example_project/features/main/questionnaire/data/models/questionnaire_progress_response.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_progress_entity.dart';

extension QuestionnaireProgressResponseMapper on QuestionnaireProgressResponse {
  QuestionnaireProgressEntity toEntity() => QuestionnaireProgressEntity(
    answeredQuestionsCount: answeredQuestionsCount,
    totalQuestionsCount: totalQuestionsCount,
    remainingQuestionsCount: remainingQuestionsCount,
    progressPercent: progressPercent,
  );
}
