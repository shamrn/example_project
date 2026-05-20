import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_progress_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_session_entity.freezed.dart';

@freezed
abstract class QuestionnaireSessionEntity with _$QuestionnaireSessionEntity {
  const factory QuestionnaireSessionEntity({
    required int userId,
    required QuestionnaireProgressEntity progress,
    required QuestionnaireQuestionEntity? question,
  }) = _QuestionnaireSessionEntity;

  const QuestionnaireSessionEntity._();

  bool get isCompleted => question == null;
}
