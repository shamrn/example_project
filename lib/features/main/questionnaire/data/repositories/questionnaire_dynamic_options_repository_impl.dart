import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_api_error_logger.dart';
import 'package:example_project/common/services/loggers/external_logger/external_log_details.dart';
import 'package:example_project/features/common/helpers/api_dio_error_message_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_exception_helper.dart';
import 'package:example_project/features/common/helpers/api_dio_retry_request_helper.dart';
import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/data/data_sources/questionnaire_dynamic_options_data_source.dart';
import 'package:example_project/features/main/questionnaire/data/mappers/questionnaire_dynamic_option_response_mapper.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_dynamic_options_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: QuestionnaireDynamicOptionsRepository)
class QuestionnaireDynamicOptionsRepositoryImpl
    implements QuestionnaireDynamicOptionsRepository {
  const QuestionnaireDynamicOptionsRepositoryImpl({
    required QuestionnaireDynamicOptionsDataSource dynamicOptionsDataSource,
    required ExternalApiErrorLogger externalApiErrorLogger,
  }) : _dynamicOptionsDataSource = dynamicOptionsDataSource,
       _externalApiErrorLogger = externalApiErrorLogger;

  final QuestionnaireDynamicOptionsDataSource _dynamicOptionsDataSource;
  final ExternalApiErrorLogger _externalApiErrorLogger;

  static const _retryHelper =
      ApiDioRetryRequestHelper<List<QuestionnaireDynamicOptionEntity>>(
        attempts: 3,
        lastDelay: Duration(milliseconds: 500),
      );

  @override
  Future<Result<QuestionnaireErrors, List<QuestionnaireDynamicOptionEntity>>>
  getOptions({
    required int userId,
    required int questionId,
    required String query,
  }) async {
    try {
      final options = await _retryHelper.run(() async {
        final response = await _dynamicOptionsDataSource.getOptions(
          userId: userId,
          questionId: questionId,
          query: query,
        );

        return response.items.map((item) => item.toEntity()).toList();
      });

      return Success(options);
    } on DioException catch (exception, stackTrace) {
      await _externalApiErrorLogger.logDioException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireDynamicOptionsRepositoryImpl.getOptions',
        details: _buildLogDetails(
          userId: userId,
          questionId: questionId,
          query: query,
        ),
      );

      return Error(_handleDioException(exception));
    } on Exception catch (exception, stackTrace) {
      await _externalApiErrorLogger.logException(
        exception,
        stackTrace,
        methodName: 'QuestionnaireDynamicOptionsRepositoryImpl.getOptions',
        details: _buildLogDetails(
          userId: userId,
          questionId: questionId,
          query: query,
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

  List<Map<String, dynamic>> _buildLogDetails({
    required int userId,
    required int questionId,
    required String query,
  }) {
    return [
      ExternalLogDetails.feature('questionnaire'),
      ExternalLogDetails.operation('get_dynamic_options'),
      ExternalLogDetails.entityId('user', userId),
      ExternalLogDetails.entityId('question', questionId),
      ExternalLogDetails.values({'query': query, 'query_length': query.length}),
    ];
  }
}
