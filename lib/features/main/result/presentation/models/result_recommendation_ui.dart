import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_suggestion_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_recommendation_ui.freezed.dart';

@freezed
abstract class ResultRecommendationUi with _$ResultRecommendationUi {
  const factory ResultRecommendationUi({
    required int breedId,
    required String title,
    required String? imageUrl,
    required String? summary,
    required String? note,
    required int? score,
    required List<String> highlights,
    required bool isMain,
  }) = _ResultRecommendationUi;

  factory ResultRecommendationUi.fromSuggestion(
    ResultCompatibilitySuggestionEntity entity,
  ) {
    return ResultRecommendationUi(
      breedId: entity.breedId ?? 0,
      title: entity.breedName ?? '',
      imageUrl: entity.imageUrl,
      summary: entity.summary,
      note: entity.note,
      score: entity.score,
      highlights: entity.requirementHighlights,
      isMain: false,
    );
  }

  static ResultRecommendationUi? fromMainOrNull(
    ResultCompatibilityEntity entity,
  ) {
    final breedId = entity.breedId;
    final breedName = entity.breedName;

    if (breedId == null || breedName == null || breedName.isEmpty) {
      return null;
    }

    return ResultRecommendationUi(
      breedId: breedId,
      title: breedName,
      imageUrl: entity.imageUrl,
      summary: entity.summary,
      note: null,
      score: entity.score,
      highlights: entity.requirementHighlights,
      isMain: true,
    );
  }
}
