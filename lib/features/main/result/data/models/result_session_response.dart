import 'package:example_project/features/main/result/data/models/result_compatibility_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_session_response.freezed.dart';
part 'result_session_response.g.dart';

@freezed
abstract class ResultSessionResponse with _$ResultSessionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResultSessionResponse({
    ResultCompatibilityResponse? compatibility,
  }) = _ResultSessionResponse;

  factory ResultSessionResponse.fromJson(Map<String, dynamic> json) =>
      _$ResultSessionResponseFromJson(json);
}
