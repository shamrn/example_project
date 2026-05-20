import 'package:example_project/common/services/loggers/external_logger/domain/external_logger_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ExternalLoggerUseCase {
  const ExternalLoggerUseCase({
    required ExternalLoggerRepository externalLoggerRepository,
  }) : _externalLoggerRepository = externalLoggerRepository;

  final ExternalLoggerRepository _externalLoggerRepository;

  Future<void> logException(
    Exception exception,
    StackTrace stackTrace, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) => _externalLoggerRepository.logException(
    exception,
    stackTrace,
    methodName: methodName,
    details: details,
  );

  Future<void> logMessage(
    String message, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) => _externalLoggerRepository.logMessage(
    message,
    methodName: methodName,
    details: details,
  );
}
