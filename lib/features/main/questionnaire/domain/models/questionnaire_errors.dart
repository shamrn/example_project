import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_errors.freezed.dart';

@freezed
abstract class QuestionnaireErrors with _$QuestionnaireErrors {
  const factory QuestionnaireErrors({
    @Default(false) bool isServerError,
    @Default(false) bool isUnknownError,
    @Default(false) bool isNoInternetError,
    @Default(false) bool isEmptyError,
    @Default(false) bool isRequiredQuestionError,
    String? serverMessage,
  }) = _QuestionnaireErrors;
}
