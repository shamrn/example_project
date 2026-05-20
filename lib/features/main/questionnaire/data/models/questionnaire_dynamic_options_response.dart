import 'package:example_project/features/main/questionnaire/data/models/questionnaire_dynamic_option_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_dynamic_options_response.freezed.dart';
part 'questionnaire_dynamic_options_response.g.dart';

@freezed
abstract class QuestionnaireDynamicOptionsResponse
    with _$QuestionnaireDynamicOptionsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionnaireDynamicOptionsResponse({
    @Default([]) List<QuestionnaireDynamicOptionResponse> items,
  }) = _QuestionnaireDynamicOptionsResponse;

  factory QuestionnaireDynamicOptionsResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$QuestionnaireDynamicOptionsResponseFromJson(json);
}
