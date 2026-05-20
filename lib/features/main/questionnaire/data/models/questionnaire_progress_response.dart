import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_progress_response.freezed.dart';
part 'questionnaire_progress_response.g.dart';

@freezed
abstract class QuestionnaireProgressResponse
    with _$QuestionnaireProgressResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireProgressResponse({
    @Default(0) int answeredQuestionsCount,
    @Default(0) int totalQuestionsCount,
    @Default(0) int remainingQuestionsCount,
    @Default(0) int progressPercent,
  }) = _QuestionnaireProgressResponse;

  factory QuestionnaireProgressResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireProgressResponseFromJson(json);
}
