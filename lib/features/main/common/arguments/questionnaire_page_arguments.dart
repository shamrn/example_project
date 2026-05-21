import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_page_arguments.freezed.dart';

@freezed
abstract class QuestionnairePageArguments with _$QuestionnairePageArguments {
  const factory QuestionnairePageArguments({
    @Default(false) bool forceRestart,
  }) = _QuestionnairePageArguments;
}
