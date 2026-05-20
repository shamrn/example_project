import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_user_response.freezed.dart';
part 'questionnaire_user_response.g.dart';

@freezed
abstract class QuestionnaireUserResponse with _$QuestionnaireUserResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireUserResponse({required int id}) =
      _QuestionnaireUserResponse;

  factory QuestionnaireUserResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireUserResponseFromJson(json);
}
