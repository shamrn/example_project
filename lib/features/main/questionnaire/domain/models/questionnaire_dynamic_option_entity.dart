import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_dynamic_option_entity.freezed.dart';

@freezed
abstract class QuestionnaireDynamicOptionEntity
    with _$QuestionnaireDynamicOptionEntity {
  const factory QuestionnaireDynamicOptionEntity({
    required String sourceType,
    required String code,
    required String label,
    required Map<String, dynamic> payload,
  }) = _QuestionnaireDynamicOptionEntity;
}
