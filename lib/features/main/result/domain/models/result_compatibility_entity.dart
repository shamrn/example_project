import 'package:example_project/features/main/result/domain/models/result_compatibility_suggestion_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_compatibility_entity.freezed.dart';

@freezed
abstract class ResultCompatibilityEntity with _$ResultCompatibilityEntity {
  const factory ResultCompatibilityEntity({
    required int? breedId,
    required String? breedName,
    required String? imageUrl,
    required int? score,
    required String? summary,
    required List<String> requirementHighlights,
    required ResultCompatibilityRefusalEntity? refusal,
    required List<ResultCompatibilitySuggestionEntity> suggestions,
  }) = _ResultCompatibilityEntity;
}

@freezed
abstract class ResultCompatibilityRefusalEntity
    with _$ResultCompatibilityRefusalEntity {
  const factory ResultCompatibilityRefusalEntity({
    required String? title,
    required String? externalMessage,
  }) = _ResultCompatibilityRefusalEntity;
}
