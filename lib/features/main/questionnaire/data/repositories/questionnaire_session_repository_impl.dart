import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_api_error_logger.dart';
import 'package:example_project/common/services/loggers/external_logger/external_log_details.dart';
import 'package:example_project/features/common/helpers/api_dio_error_message_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_exception_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_retry_request_helper.dart';
import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/data/data_sources/questionnaire_session_data_source.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_session_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_start_request.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_local_session_repository.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_session_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: QuestionnaireSessionRepository)
class QuestionnaireSessionRepositoryImpl
    implements QuestionnaireSessionRepository {
  const QuestionnaireSessionRepositoryImpl({
    required QuestionnaireSessionDataSource sessionDataSource,
    required QuestionnaireLocalSessionRepository localSessionRepository,
    required ExternalApiErrorLogger externalApiErrorLogger,
  }) : _sessionDataSource = sessionDataSource,
       _localSessionRepository = localSessionRepository,
       _externalApiErrorLogger = externalApiErrorLogger;

  final QuestionnaireSessionDataSource _sessionDataSource;
  final QuestionnaireLocalSessionRepository _localSessionRepository;
  final ExternalApiErrorLogger _externalApiErrorLogger;

  static const _retryHelper =
      ApiDioRetryRequestHelper<QuestionnaireSessionEntity>(
        attempts: 3,
        lastDelay: Duration(milliseconds: 500),
      );

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> startOrResume(
    String externalId,
  ) async {
    final savedUserId = _localSessionRepository.getUserId();
    final savedExternalId = _localSessionRepository.getExternalId();

    if (savedUserId != null && savedExternalId == externalId) {
      return getSession(savedUserId);
    }

    return _startNewSession(externalId);
  }

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> restart(
    String externalId,
  ) async {
    await _localSessionRepository.clearSession();

    return _startNewSession(externalId);
  }

  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>>
  _startNewSession(String externalId) async {
    try {
      final entity = await _retryHelper.run(() async {
        final response = await _sessionDataSource.start(
          QuestionnaireStartRequest(externalId: externalId),
        );

        return response.toEntity();
      });

      await _localSessionRepository.saveSession(
        userId: entity.userId,
        externalId: externalId,
      );

      return Success(entity);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl._startNewSession',
        details: _buildStartNewSessionLogDetails(externalId),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl._startNewSession',
        details: _buildStartNewSessionLogDetails(externalId),
      );

      return const Error(QuestionnaireErrors(isUnknownError: true));
    }
  }

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> getSession(
    int userId,
  ) async {
    try {
      final entity = await _retryHelper.run(() async {
        final response = await _sessionDataSource.getSession(userId);

        return response.toEntity();
      });

      return Success(entity);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl.getSession',
        details: _buildUserLogDetails(operation: 'get_session', userId: userId),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl.getSession',
        details: _buildUserLogDetails(operation: 'get_session', userId: userId),
      );

      return const Error(QuestionnaireErrors(isUnknownError: true));
    }
  }

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>>
  getNextQuestion(int userId) async {
    try {
      final entity = await _retryHelper.run(() async {
        final response = await _sessionDataSource.getNextQuestion(userId);

        return response.toEntity();
      });

      return Success(entity);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl.getNextQuestion',
        details: _buildUserLogDetails(
          operation: 'get_next_question',
          userId: userId,
        ),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireSessionRepositoryImpl.getNextQuestion',
        details: _buildUserLogDetails(
          operation: 'get_next_question',
          userId: userId,
        ),
      );

      return const Error(QuestionnaireErrors(isUnknownError: true));
    }
  }

  QuestionnaireErrors _handleDioException(DioException exception) {
    final serverMessage = ApiDioErrorMessageHelper.getMessage(exception);

    if (ApiDioExceptionHelper.isNoInternetError(exception)) {
      return QuestionnaireErrors(
        isNoInternetError: true,
        serverMessage: serverMessage,
      );
    }

    return QuestionnaireErrors(
      isServerError: true,
      serverMessage: serverMessage,
    );
  }

  List<Map<String, dynamic>> _buildStartNewSessionLogDetails(
    String externalId,
  ) {
    return [
      ExternalLogDetails.feature('questionnaire'),
      ExternalLogDetails.operation('start_new_session'),
      ExternalLogDetails.values({'external_id': externalId}),
    ];
  }

  List<Map<String, dynamic>> _buildUserLogDetails({
    required String operation,
    required int userId,
  }) {
    return [
      ExternalLogDetails.feature('questionnaire'),
      ExternalLogDetails.operation(operation),
      ExternalLogDetails.entityId('user', userId),
    ];
  }
}
