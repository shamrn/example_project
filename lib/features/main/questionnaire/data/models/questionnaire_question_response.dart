import 'package:example_project/features/main/questionnaire/data/models/questionnaire_option_response.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_question_type_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_question_response.freezed.dart';
part 'questionnaire_question_response.g.dart';

@freezed
abstract class QuestionnaireQuestionResponse
    with _$QuestionnaireQuestionResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireQuestionResponse({
    required int id,
    required String title,
    required QuestionnaireQuestionTypeData questionType,
    String? helpText,
    @Default([]) List<QuestionnaireOptionResponse> options,
    @Default({}) Map<String, dynamic> configJson,
  }) = _QuestionnaireQuestionResponse;

  factory QuestionnaireQuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireQuestionResponseFromJson(json);
}
