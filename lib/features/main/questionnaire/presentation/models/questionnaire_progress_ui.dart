import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_progress_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_progress_ui.freezed.dart';

@freezed
abstract class QuestionnaireProgressUi with _$QuestionnaireProgressUi {
  const factory QuestionnaireProgressUi({
    required int answeredQuestionsCount,
    required int totalQuestionsCount,
    required int remainingQuestionsCount,
    required int progressPercent,
  }) = _QuestionnaireProgressUi;

  factory QuestionnaireProgressUi.fromEntity(
    QuestionnaireProgressEntity entity,
  ) => QuestionnaireProgressUi(
    answeredQuestionsCount: entity.answeredQuestionsCount,
    totalQuestionsCount: entity.totalQuestionsCount,
    remainingQuestionsCount: entity.remainingQuestionsCount,
    progressPercent: entity.progressPercent,
  );
}
