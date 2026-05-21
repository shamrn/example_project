import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_effect.freezed.dart';

@freezed
sealed class ResultEffect with _$ResultEffect {
  const factory ResultEffect.unknownError() = UnknownError;

  const factory ResultEffect.serverError(String? message) = ServerError;

  const factory ResultEffect.noInternetError() = NoInternetError;

  const factory ResultEffect.restartQuestionnaire() = RestartQuestionnaire;
}
