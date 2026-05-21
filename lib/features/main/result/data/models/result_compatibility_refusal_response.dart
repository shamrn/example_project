import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_compatibility_refusal_response.freezed.dart';
part 'result_compatibility_refusal_response.g.dart';

@freezed
abstract class ResultCompatibilityRefusalResponse
    with _$ResultCompatibilityRefusalResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResultCompatibilityRefusalResponse({
    required String? title,
    required String? externalMessage,
  }) = _ResultCompatibilityRefusalResponse;

  factory ResultCompatibilityRefusalResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$ResultCompatibilityRefusalResponseFromJson(json);
}
