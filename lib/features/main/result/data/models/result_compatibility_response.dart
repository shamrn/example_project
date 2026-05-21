import 'package:example_project/features/main/result/data/models/result_compatibility_refusal_response.dart';
import 'package:example_project/features/main/result/data/models/result_compatibility_suggestion_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_compatibility_response.freezed.dart';

part 'result_compatibility_response.g.dart';

@freezed
abstract class ResultCompatibilityResponse with _$ResultCompatibilityResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResultCompatibilityResponse({
    required ResultCompatibilityRefusalResponse? refusal,
    required int? breedId,
    required String? breedName,
    required String? imageUrl,
    required int? score,
    required String? summary,
    @Default([]) List<String> requirementHighlights,
    @Default([]) List<ResultCompatibilitySuggestionResponse> suggestions,
  }) = _ResultCompatibilityResponse;

  factory ResultCompatibilityResponse.fromJson(Map<String, dynamic> json) =>
      _$ResultCompatibilityResponseFromJson(json);
}
