import 'package:freezed_annotation/freezed_annotation.dart';

enum QuestionnaireQuestionTypeData {
  @JsonValue('single_choice')
  singleChoice,
  @JsonValue('multiple_choice')
  multipleChoice,
  @JsonValue('dynamic_options')
  dynamicOptions,
  @JsonValue('search_select')
  searchSelect,
}
