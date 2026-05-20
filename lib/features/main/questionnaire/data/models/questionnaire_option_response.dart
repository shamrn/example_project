import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_option_response.freezed.dart';
part 'questionnaire_option_response.g.dart';

@freezed
abstract class QuestionnaireOptionResponse with _$QuestionnaireOptionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireOptionResponse({
    required int id,
    required String code,
    required String label,
  }) = _QuestionnaireOptionResponse;

  factory QuestionnaireOptionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireOptionResponseFromJson(json);
}
