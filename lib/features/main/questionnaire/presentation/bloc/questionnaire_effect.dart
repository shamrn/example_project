import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_effect.freezed.dart';

@freezed
sealed class QuestionnaireEffect with _$QuestionnaireEffect {
  const factory QuestionnaireEffect.unknownError() = UnknownError;

  const factory QuestionnaireEffect.serverError(String? message) = ServerError;

  const factory QuestionnaireEffect.noInternetError() = NoInternetError;

  const factory QuestionnaireEffect.requiredQuestion() = RequiredQuestion;

  const factory QuestionnaireEffect.openResult(int userId) = OpenResult;
}
