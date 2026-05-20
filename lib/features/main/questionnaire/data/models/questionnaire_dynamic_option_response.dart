import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_dynamic_option_response.freezed.dart';
part 'questionnaire_dynamic_option_response.g.dart';

@freezed
abstract class QuestionnaireDynamicOptionResponse
    with _$QuestionnaireDynamicOptionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireDynamicOptionResponse({
    required String sourceType,
    required String code,
    required String label,
    @Default({}) Map<String, dynamic> payload,
  }) = _QuestionnaireDynamicOptionResponse;

  factory QuestionnaireDynamicOptionResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$QuestionnaireDynamicOptionResponseFromJson(json);
}
