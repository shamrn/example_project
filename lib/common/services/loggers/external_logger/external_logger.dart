import 'package:example_project/common/services/loggers/external_logger/domain/external_logger_use_case.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ExternalLogger {
  const ExternalLogger({required ExternalLoggerUseCase externalLoggerUseCase})
    : _externalLoggerUseCase = externalLoggerUseCase;

  final ExternalLoggerUseCase _externalLoggerUseCase;

  Future<void> logException(
    Exception exception,
    StackTrace stackTrace, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) async {
    await _externalLoggerUseCase.logException(
      exception,
      stackTrace,
      methodName: methodName,
      details: details,
    );
  }

  Future<void> logMessage(
    String message, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) async {
    await _externalLoggerUseCase.logMessage(
      message,
      methodName: methodName,
      details: details,
    );
  }
}
