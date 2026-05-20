import 'package:example_project/features/main/questionnaire/data/models/questionnaire_selected_value_request.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_answer_request.freezed.dart';
part 'questionnaire_answer_request.g.dart';

@freezed
abstract class QuestionnaireAnswerRequest with _$QuestionnaireAnswerRequest {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory QuestionnaireAnswerRequest({
    required int questionId,
    int? optionId,
    List<int>? optionIds,
    QuestionnaireSelectedValueRequest? selectedValue,
  }) = _QuestionnaireAnswerRequest;

  factory QuestionnaireAnswerRequest.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireAnswerRequestFromJson(json);
}
