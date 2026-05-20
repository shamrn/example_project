import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_progress_entity.freezed.dart';

@freezed
abstract class QuestionnaireProgressEntity with _$QuestionnaireProgressEntity {
  const factory QuestionnaireProgressEntity({
    required int answeredQuestionsCount,
    required int totalQuestionsCount,
    required int remainingQuestionsCount,
    required int progressPercent,
  }) = _QuestionnaireProgressEntity;
}
