import 'package:example_project/features/main/result/data/models/result_compatibility_suggestion_response.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_suggestion_entity.dart';

extension ResultCompatibilitySuggestionResponseMapper
    on ResultCompatibilitySuggestionResponse {
  ResultCompatibilitySuggestionEntity toEntity() {
    return ResultCompatibilitySuggestionEntity(
      breedId: breedId,
      breedName: breedName,
      imageUrl: imageUrl,
      score: score,
      summary: summary,
      note: note,
      requirementHighlights: requirementHighlights,
    );
  }
}
