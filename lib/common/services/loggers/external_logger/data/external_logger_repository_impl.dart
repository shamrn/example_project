import 'package:example_project/common/services/loggers/external_logger/domain/external_logger_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

@LazySingleton(as: ExternalLoggerRepository)
class ExternalLoggerRepositoryImpl implements ExternalLoggerRepository {
  @override
  Future<void> logException(
    Exception exception,
    StackTrace stackTrace, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) async {
    await Sentry.captureException(
      exception,
      stackTrace: stackTrace,
      withScope: (scope) {
        if (methodName != null) {
          scope.setTag('method', methodName);
        }
        if (details != null) {
          for (final detail in details) {
            detail.forEach((key, value) {
              scope.setContexts(key, value);
            });
          }
        }
      },
    );
  }

  @override
  Future<void> logMessage(
    String message, {
    String? methodName,
    List<Map<String, dynamic>>? details,
  }) async {
    await Sentry.captureMessage(
      message,
      withScope: (scope) {
        if (methodName != null) {
          scope.setTag('method', methodName);
        }
        if (details != null) {
          for (final detail in details) {
            detail.forEach((key, value) {
              scope.setContexts(key, value);
            });
          }
        }
      },
    );
  }
}
