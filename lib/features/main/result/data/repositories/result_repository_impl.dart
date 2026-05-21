import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_api_error_logger.dart';
import 'package:example_project/common/services/loggers/external_logger/external_log_details.dart';
import 'package:example_project/features/common/helpers/api_dio_error_message_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_exception_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_retry_request_helper.dart';
import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/result/data/data_sources/result_data_source.dart';
import 'package:example_project/features/main/result/data/mappers/result_compatibility_response_mapper.dart';
import 'package:example_project/features/main/result/data/models/result_event_request.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/domain/repositories/result_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultRepository)
class ResultRepositoryImpl implements ResultRepository {
  const ResultRepositoryImpl({
    required ResultDataSource resultDataSource,
    required ExternalApiErrorLogger externalApiErrorLogger,
  }) : _resultDataSource = resultDataSource,
       _externalApiErrorLogger = externalApiErrorLogger;

  final ResultDataSource _resultDataSource;
  final ExternalApiErrorLogger _externalApiErrorLogger;

  static const _retryHelper =
      ApiDioRetryRequestHelper<ResultCompatibilityEntity?>(
        attempts: 3,
        lastDelay: Duration(milliseconds: 500),
      );

  @override
  Future<Result<ResultErrors, ResultCompatibilityEntity>> getResult({
    required int userId,
  }) async {
    try {
      final compatibility = await _retryHelper.run(() async {
        final response = await _resultDataSource.getSession(userId: userId);

        return response.compatibility?.toEntity();
      });

      if (compatibility == null) {
        await _externalApiErrorLogger.logException(
          Exception('Result compatibility is empty'),
          StackTrace.current,
          methodName: 'ResultRepositoryImpl.getResult',
          details: _buildLogDetails(operation: 'get_result', userId: userId),
        );

        return const Error(ResultErrors(isServerError: true));
      }

      return Success(compatibility);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'ResultRepositoryImpl.getResult',
        details: _buildLogDetails(operation: 'get_result', userId: userId),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'ResultRepositoryImpl.getResult',
        details: _buildLogDetails(operation: 'get_result', userId: userId),
      );

      return const Error(ResultErrors(isUnknownError: true));
    }
  }

  @override
  Future<void> markViewed({
    required int userId,
    required int breedId,
    required int? suggestionRank,
  }) async {
    try {
      await _resultDataSource.sendEvent(
        userId: userId,
        request: ResultEventRequest(
          eventType: 'result_viewed',
          breedId: breedId,
          suggestionRank: suggestionRank,
        ),
      );
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'ResultRepositoryImpl.markViewed',
        details: _buildMarkViewedLogDetails(
          userId: userId,
          breedId: breedId,
          suggestionRank: suggestionRank,
        ),
      );
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'ResultRepositoryImpl.markViewed',
        details: _buildMarkViewedLogDetails(
          userId: userId,
          breedId: breedId,
          suggestionRank: suggestionRank,
        ),
      );
    }
  }

  ResultErrors _handleDioException(DioException exception) {
    final serverMessage = ApiDioErrorMessageHelper.getMessage(exception);

    if (ApiDioExceptionHelper.isNoInternetError(exception)) {
      return ResultErrors(
        isNoInternetError: true,
        serverMessage: serverMessage,
      );
    }

    return ResultErrors(isServerError: true, serverMessage: serverMessage);
  }

  List<Map<String, dynamic>> _buildLogDetails({
    required String operation,
    required int userId,
  }) {
    return [
      ExternalLogDetails.feature('result'),
      ExternalLogDetails.operation(operation),
      ExternalLogDetails.entityId('user', userId),
    ];
  }

  List<Map<String, dynamic>> _buildMarkViewedLogDetails({
    required int userId,
    required int breedId,
    required int? suggestionRank,
  }) {
    return [
      ExternalLogDetails.feature('result'),
      ExternalLogDetails.operation('mark_viewed'),
      ExternalLogDetails.entityId('user', userId),
      ExternalLogDetails.entityId('breed', breedId),
      ExternalLogDetails.values({'suggestion_rank': suggestionRank}),
    ];
  }
}
