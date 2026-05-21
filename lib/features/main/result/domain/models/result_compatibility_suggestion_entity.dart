import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_compatibility_suggestion_entity.freezed.dart';

@freezed
abstract class ResultCompatibilitySuggestionEntity
    with _$ResultCompatibilitySuggestionEntity {
  const factory ResultCompatibilitySuggestionEntity({
    required int? breedId,
    required String? breedName,
    required String? imageUrl,
    required int? score,
    required String? summary,
    required String? note,
    required List<String> requirementHighlights,
  }) = _ResultCompatibilitySuggestionEntity;
}
