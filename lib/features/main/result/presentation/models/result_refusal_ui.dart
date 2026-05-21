import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_refusal_ui.freezed.dart';

@freezed
abstract class ResultRefusalUi with _$ResultRefusalUi {
  const factory ResultRefusalUi({
    required String title,
    required String description,
  }) = _ResultRefusalUi;

  factory ResultRefusalUi.fromEntity(ResultCompatibilityEntity entity) {
    return ResultRefusalUi(
      title: entity.refusal?.title ?? '',
      description: entity.refusal?.externalMessage ?? entity.summary ?? '',
    );
  }

  const ResultRefusalUi._();

  bool get isValid => title.isNotEmpty || description.isNotEmpty;
}
