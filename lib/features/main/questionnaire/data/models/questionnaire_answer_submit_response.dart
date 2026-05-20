import 'package:example_project/features/main/questionnaire/data/models/questionnaire_session_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_answer_submit_response.freezed.dart';
part 'questionnaire_answer_submit_response.g.dart';

@freezed
abstract class QuestionnaireAnswerSubmitResponse
    with _$QuestionnaireAnswerSubmitResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireAnswerSubmitResponse({
    required QuestionnaireSessionResponse session,
  }) = _QuestionnaireAnswerSubmitResponse;

  factory QuestionnaireAnswerSubmitResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$QuestionnaireAnswerSubmitResponseFromJson(json);
}
