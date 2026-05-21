import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_errors.freezed.dart';

@freezed
abstract class ResultErrors with _$ResultErrors {
  const factory ResultErrors({
    @Default(false) bool isUnknownError,
    @Default(false) bool isServerError,
    @Default(false) bool isNoInternetError,
    @Default(false) bool isEmptyError,
    String? serverMessage,
  }) = _ResultErrors;
}
