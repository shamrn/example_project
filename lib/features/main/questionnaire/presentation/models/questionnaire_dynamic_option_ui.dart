import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_dynamic_option_ui.freezed.dart';

@freezed
abstract class QuestionnaireDynamicOptionUi
    with _$QuestionnaireDynamicOptionUi {
  const factory QuestionnaireDynamicOptionUi({
    required String sourceType,
    required String code,
    required String label,
    required Map<String, dynamic> payload,
  }) = _QuestionnaireDynamicOptionUi;

  factory QuestionnaireDynamicOptionUi.fromEntity(
    QuestionnaireDynamicOptionEntity entity,
  ) => QuestionnaireDynamicOptionUi(
    sourceType: entity.sourceType,
    code: entity.code,
    label: entity.label,
    payload: entity.payload,
  );

  const QuestionnaireDynamicOptionUi._();

  QuestionnaireDynamicOptionEntity toEntity() =>
      QuestionnaireDynamicOptionEntity(
        sourceType: sourceType,
        code: code,
        label: label,
        payload: payload,
      );
}
