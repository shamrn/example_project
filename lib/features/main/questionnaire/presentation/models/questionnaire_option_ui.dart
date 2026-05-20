import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_option_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_option_ui.freezed.dart';

@freezed
abstract class QuestionnaireOptionUi with _$QuestionnaireOptionUi {
  const factory QuestionnaireOptionUi({
    required int id,
    required String code,
    required String label,
  }) = _QuestionnaireOptionUi;

  factory QuestionnaireOptionUi.fromEntity(QuestionnaireOptionEntity entity) =>
      QuestionnaireOptionUi(
        id: entity.id,
        code: entity.code,
        label: entity.label,
      );
}
