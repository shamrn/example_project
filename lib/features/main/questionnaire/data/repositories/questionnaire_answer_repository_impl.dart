import 'dart:io';

import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_api_error_logger.dart';
import 'package:example_project/common/services/loggers/external_logger/external_log_details.dart';
import 'package:example_project/features/common/helpers/api_dio_error_message_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_exception_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_retry_request_helper.dart';
import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/data/data_sources/questionnaire_answer_data_source.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_answer_request_mapper.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_session_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_answer_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_session_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_answer_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: QuestionnaireAnswerRepository)
class QuestionnaireAnswerRepositoryImpl
    implements QuestionnaireAnswerRepository {
  const QuestionnaireAnswerRepositoryImpl({
    required QuestionnaireAnswerDataSource answerDataSource,
    required ExternalApiErrorLogger externalApiErrorLogger,
  }) : _answerDataSource = answerDataSource,
       _externalApiErrorLogger = externalApiErrorLogger;

  final QuestionnaireAnswerDataSource _answerDataSource;
  final ExternalApiErrorLogger _externalApiErrorLogger;

  static const _retryHelper =
      ApiDioRetryRequestHelper<QuestionnaireSessionEntity>(
        attempts: 3,
        lastDelay: Duration(milliseconds: 500),
      );

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> sendAnswer({
    required int userId,
    required QuestionnaireAnswerEntity answer,
  }) async {
    try {
      final entity = await _retryHelper.run(() async {
        final response = await _answerDataSource.sendAnswer(
          userId,
          answer.toRequest(),
        );

        return response.session.toEntity();
      });

      return Success(entity);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireAnswerRepositoryImpl.sendAnswer',
        details: _buildSendAnswerLogDetails(userId: userId, answer: answer),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireAnswerRepositoryImpl.sendAnswer',
        details: _buildSendAnswerLogDetails(userId: userId, answer: answer),
      );

      return const Error(QuestionnaireErrors(isUnknownError: true));
    }
  }

  @override
  Future<Result<QuestionnaireErrors, QuestionnaireSessionEntity>> skipQuestion({
    required int userId,
    required int questionId,
  }) async {
    try {
      final entity = await _retryHelper.run(() async {
        final response = await _answerDataSource.skipQuestion(
          userId,
          questionId,
        );

        return response.toEntity();
      });

      return Success(entity);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireAnswerRepositoryImpl.skipQuestion',
        details: _buildSkipQuestionLogDetails(
          userId: userId,
          questionId: questionId,
        ),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireAnswerRepositoryImpl.skipQuestion',
        details: _buildSkipQuestionLogDetails(
          userId: userId,
          questionId: questionId,
        ),
      );

      return const Error(QuestionnaireErrors(isUnknownError: true));
    }
  }

  QuestionnaireErrors _handleDioException(DioException exception) {
    final serverMessage = ApiDioErrorMessageHelper.getMessage(exception);

    if (exception.response?.statusCode == HttpStatus.unprocessableEntity) {
      return QuestionnaireErrors(
        isRequiredQuestionError: true,
        serverMessage: serverMessage,
      );
    }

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

  List<Map<String, dynamic>> _buildSendAnswerLogDetails({
    required int userId,
    required QuestionnaireAnswerEntity answer,
  }) {
    return [
      ExternalLogDetails.feature('questionnaire'),
      ExternalLogDetails.operation('send_answer'),
      ExternalLogDetails.entityId('user', userId),
      ExternalLogDetails.values({'answer_type': answer.runtimeType.toString()}),
    ];
  }

  List<Map<String, dynamic>> _buildSkipQuestionLogDetails({
    required int userId,
    required int questionId,
  }) {
    return [
      ExternalLogDetails.feature('questionnaire'),
      ExternalLogDetails.operation('skip_question'),
      ExternalLogDetails.entityId('user', userId),
      ExternalLogDetails.entityId('question', questionId),
    ];
  }
}
