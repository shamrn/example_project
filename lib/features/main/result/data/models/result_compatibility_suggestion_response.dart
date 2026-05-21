import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_compatibility_suggestion_response.freezed.dart';
part 'result_compatibility_suggestion_response.g.dart';

@freezed
abstract class ResultCompatibilitySuggestionResponse
    with _$ResultCompatibilitySuggestionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResultCompatibilitySuggestionResponse({
    required int? breedId,
    required String? breedName,
    required String? imageUrl,
    required int? score,
    required String? summary,
    required String? note,
    @Default([]) List<String> requirementHighlights,
  }) = _ResultCompatibilitySuggestionResponse;

  factory ResultCompatibilitySuggestionResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$ResultCompatibilitySuggestionResponseFromJson(json);
}
