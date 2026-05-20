import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_option_entity.freezed.dart';

@freezed
abstract class QuestionnaireOptionEntity with _$QuestionnaireOptionEntity {
  const factory QuestionnaireOptionEntity({
    required int id,
    required String code,
    required String label,
  }) = _QuestionnaireOptionEntity;
}
