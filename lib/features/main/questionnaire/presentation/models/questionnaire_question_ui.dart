import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_type.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_option_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_question_ui.freezed.dart';

@freezed
abstract class QuestionnaireQuestionUi with _$QuestionnaireQuestionUi {
  const factory QuestionnaireQuestionUi({
    required int id,
    required String title,
    required String? helpText,
    required QuestionnaireQuestionType type,
    required List<QuestionnaireOptionUi> options,
  }) = _QuestionnaireQuestionUi;

  factory QuestionnaireQuestionUi.fromEntity(
    QuestionnaireQuestionEntity entity,
  ) => QuestionnaireQuestionUi(
    id: entity.id,
    title: entity.title,
    helpText: entity.helpText,
    type: entity.type,
    options: entity.options.map(QuestionnaireOptionUi.fromEntity).toList(),
  );
}
