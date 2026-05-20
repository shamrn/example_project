import 'package:example_project/features/main/questionnaire/data/models/questionnaire_progress_response.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_question_response.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_user_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_session_response.freezed.dart';
part 'questionnaire_session_response.g.dart';

@freezed
abstract class QuestionnaireSessionResponse
    with _$QuestionnaireSessionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireSessionResponse({
    required QuestionnaireUserResponse user,
    required QuestionnaireProgressResponse stats,
    QuestionnaireQuestionResponse? nextQuestion,
  }) = _QuestionnaireSessionResponse;

  factory QuestionnaireSessionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireSessionResponseFromJson(json);
}
