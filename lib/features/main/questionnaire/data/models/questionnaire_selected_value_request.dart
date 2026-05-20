import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_selected_value_request.freezed.dart';
part 'questionnaire_selected_value_request.g.dart';

@freezed
abstract class QuestionnaireSelectedValueRequest
    with _$QuestionnaireSelectedValueRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireSelectedValueRequest({
    required String sourceType,
    required String code,
    required String label,
    required Map<String, dynamic> payload,
  }) = _QuestionnaireSelectedValueRequest;

  factory QuestionnaireSelectedValueRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$QuestionnaireSelectedValueRequestFromJson(json);
}
