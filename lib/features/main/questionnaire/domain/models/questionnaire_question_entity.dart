import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_option_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_question_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_question_entity.freezed.dart';

@freezed
abstract class QuestionnaireQuestionEntity with _$QuestionnaireQuestionEntity {
  const factory QuestionnaireQuestionEntity({
    required int id,
    required String title,
    required String? helpText,
    required QuestionnaireQuestionType type,
    required List<QuestionnaireOptionEntity> options,
  }) = _QuestionnaireQuestionEntity;
}
