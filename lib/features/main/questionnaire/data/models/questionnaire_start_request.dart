import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_start_request.freezed.dart';
part 'questionnaire_start_request.g.dart';

@freezed
abstract class QuestionnaireStartRequest with _$QuestionnaireStartRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireStartRequest({required String externalId}) =
      _QuestionnaireStartRequest;

  factory QuestionnaireStartRequest.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireStartRequestFromJson(json);
}
