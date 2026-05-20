import 'dart:io';

import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_logger.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ExternalApiErrorLogger {
  const ExternalApiErrorLogger({required ExternalLogger externalLogger})
    : _externalLogger = externalLogger;

  static const _config = _ExternalApiErrorLogConfig();

  final ExternalLogger _externalLogger;

  Future<void> logDioException(
    DioException exception,
    StackTrace stackTrace, {
    required String methodName,
    List<Map<String, dynamic>>? details,
    Set<int> ignoredStatusCodes = const {},
  }) async {
    if (_config.shouldIgnore(
      exception,
      ignoredStatusCodes: ignoredStatusCodes,
    )) {
      return;
    }

    final updatedDetails = [...?details, _buildDioDetails(exception)];

    if (_config.shouldLogAsMessage(exception)) {
      await _externalLogger.logMessage(
        _config.messageFor(exception),
        methodName: methodName,
        details: updatedDetails,
      );

      return;
    }

    await logException(
      exception,
      stackTrace,
      methodName: methodName,
      details: updatedDetails,
    );
  }

  Future<void> logException(
    Exception exception,
    StackTrace stackTrace, {
    required String methodName,
    List<Map<String, dynamic>>? details,
  }) async {
    await _externalLogger.logException(
      exception,
      stackTrace,
      methodName: methodName,
      details: details,
    );
  }

  Map<String, dynamic> _buildDioDetails(DioException exception) {
    final requestOptions = exception.requestOptions;
    final response = exception.response;

    return {
      'api_status_code': response?.statusCode,
      'api_error_type': exception.type.name,
      'api_method': requestOptions.method,
      'api_path': requestOptions.path,
      'api_base_url': requestOptions.baseUrl,
      'api_query_parameters': requestOptions.queryParameters,
    };
  }
}

class _ExternalApiErrorLogConfig {
  const _ExternalApiErrorLogConfig();

  static const _ignoredDioTypes = {DioExceptionType.cancel};

  static const _messageStatusCodes = {
    HttpStatus.badRequest,
    HttpStatus.tooManyRequests,
  };

  static const _ignoredStatusCodes = {
    HttpStatus.unauthorized,
    HttpStatus.paymentRequired,
    HttpStatus.forbidden,
    HttpStatus.notFound,
    HttpStatus.unprocessableEntity,
  };

  bool shouldIgnore(
    DioException exception, {
    Set<int> ignoredStatusCodes = const {},
  }) {
    final statusCode = exception.response?.statusCode;

    return _ignoredDioTypes.contains(exception.type) ||
        statusCode != null &&
            (_ignoredStatusCodes.contains(statusCode) ||
                ignoredStatusCodes.contains(statusCode));
  }

  bool shouldLogAsMessage(DioException exception) {
    final statusCode = exception.response?.statusCode;

    return statusCode != null && _messageStatusCodes.contains(statusCode);
  }

  String messageFor(DioException exception) {
    final statusCode = exception.response?.statusCode;

    if (statusCode == null) {
      return 'API request failed';
    }

    return 'API request failed with status code $statusCode';
  }
}
