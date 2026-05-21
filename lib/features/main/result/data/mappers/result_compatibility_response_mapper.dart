import 'package:example_project/features/main/result/data/mappers/result_compatibility_suggestion_response_mapper.dart';
import 'package:example_project/features/main/result/data/models/result_compatibility_response.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';

extension ResultCompatibilityResponseMapper on ResultCompatibilityResponse {
  ResultCompatibilityEntity toEntity() {
    return ResultCompatibilityEntity(
      breedId: breedId,
      breedName: breedName,
      imageUrl: imageUrl,
      score: score,
      summary: summary,
      requirementHighlights: requirementHighlights,
      refusal: refusal == null
          ? null
          : ResultCompatibilityRefusalEntity(
              title: refusal!.title,
              externalMessage: refusal!.externalMessage,
            ),
      suggestions: suggestions
          .map((suggestion) => suggestion.toEntity())
          .toList(),
    );
  }
}
