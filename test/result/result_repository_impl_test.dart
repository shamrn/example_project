import 'package:dio/dio.dart';
import 'package:example_project/common/services/loggers/external_logger/external_api_error_logger.dart';
import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/result/data/data_sources/result_data_source.dart';
import 'package:example_project/features/main/result/data/models/result_compatibility_response.dart';
import 'package:example_project/features/main/result/data/models/result_compatibility_suggestion_response.dart';
import 'package:example_project/features/main/result/data/models/result_event_request.dart';
import 'package:example_project/features/main/result/data/models/result_session_response.dart';
import 'package:example_project/features/main/result/data/repositories/result_repository_impl.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_suggestion_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'result_repository_impl_test.mocks.dart';

@GenerateMocks([ResultDataSource, ExternalApiErrorLogger])
void main() {
  late MockResultDataSource mockDataSource;
  late MockExternalApiErrorLogger mockExternalApiErrorLogger;
  late ResultRepositoryImpl repository;

  const compatibilityResponse = ResultCompatibilityResponse(
    breedId: 10,
    breedName: 'test name',
    imageUrl: 'test url',
    score: 91,
    summary: 'test summary.',
    requirementHighlights: ['test highlight'],
    refusal: null,
    suggestions: [
      ResultCompatibilitySuggestionResponse(
        breedId: 11,
        breedName: 'test suggestion name',
        imageUrl: 'test suggestion url',
        score: 82,
        summary: 'test suggestion summary.',
        note: 'test note',
        requirementHighlights: ['test suggestion highlight'],
      ),
    ],
  );

  const compatibilityEntity = ResultCompatibilityEntity(
    breedId: 10,
    breedName: 'test name',
    imageUrl: 'test url',
    score: 91,
    summary: 'test summary.',
    requirementHighlights: ['test highlight'],
    refusal: null,
    suggestions: [
      ResultCompatibilitySuggestionEntity(
        breedId: 11,
        breedName: 'test suggestion name',
        imageUrl: 'test suggestion url',
        score: 82,
        summary: 'test suggestion summary.',
        note: 'test note',
        requirementHighlights: ['test suggestion highlight'],
      ),
    ],
  );

  const emptySessionResponse = ResultSessionResponse();

  final dioException = DioException(
    requestOptions: RequestOptions(path: 'test path'),
    response: Response(
      requestOptions: RequestOptions(path: 'test path'),
      statusCode: 500,
      data: {'detail': 'Server failed'},
    ),
  );

  setUp(() {
    mockDataSource = MockResultDataSource();
    mockExternalApiErrorLogger = MockExternalApiErrorLogger();

    repository = ResultRepositoryImpl(
      resultDataSource: mockDataSource,
      externalApiErrorLogger: mockExternalApiErrorLogger,
    );

    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      const Success(compatibilityEntity),
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      const Error(ResultErrors(isServerError: true)),
    );

    when(
      mockExternalApiErrorLogger.logException(
        any,
        any,
        methodName: anyNamed('methodName'),
        details: anyNamed('details'),
      ),
    ).thenAnswer((_) async {});

    when(
      mockExternalApiErrorLogger.logDioException(
        any,
        any,
        methodName: anyNamed('methodName'),
        details: anyNamed('details'),
      ),
    ).thenAnswer((_) async {});
  });

  test(
    '`getResult` method: returns Success with compatibility entity',
    () async {
      when(mockDataSource.getSession(userId: anyNamed('userId'))).thenAnswer(
        (_) async =>
            const ResultSessionResponse(compatibility: compatibilityResponse),
      );

      final result = await repository.getResult(userId: 1);

      expect(result, isA<Success<ResultErrors, ResultCompatibilityEntity>>());
      result.fold(
        (_) => fail('Expected Success, got Error'),
        (entity) => expect(entity, compatibilityEntity),
      );

      verify(mockDataSource.getSession(userId: 1)).called(1);
      verifyNoMoreInteractions(mockDataSource);
      verifyZeroInteractions(mockExternalApiErrorLogger);
    },
  );

  test(
    '`getResult` method: returns Error with serverError when compatibility is null',
    () async {
      when(
        mockDataSource.getSession(userId: anyNamed('userId')),
      ).thenAnswer((_) async => emptySessionResponse);

      final result = await repository.getResult(userId: 2);

      expect(result, isA<Error<ResultErrors, ResultCompatibilityEntity>>());
      result.fold(
        (error) => expect(error.isServerError, isTrue),
        (_) => fail('Expected Error, got Success'),
      );

      verify(mockDataSource.getSession(userId: 2)).called(1);
      verify(
        mockExternalApiErrorLogger.logException(
          any,
          any,
          methodName: 'ResultRepositoryImpl.getResult',
          details: anyNamed('details'),
        ),
      ).called(1);
    },
  );

  test(
    '`getResult` method: returns Error with serverError when request fails',
    () async {
      when(
        mockDataSource.getSession(userId: anyNamed('userId')),
      ).thenThrow(dioException);

      final result = await repository.getResult(userId: 3);

      expect(result, isA<Error<ResultErrors, ResultCompatibilityEntity>>());
      result.fold(
        (error) => expect(error.isServerError, isTrue),
        (_) => fail('Expected Error, got Success'),
      );

      verify(mockDataSource.getSession(userId: 3)).called(3);
      verify(
        mockExternalApiErrorLogger.logDioException(
          dioException,
          any,
          methodName: 'ResultRepositoryImpl.getResult',
          details: anyNamed('details'),
        ),
      ).called(1);
    },
  );

  test('`markViewed` method: sends result viewed event', () async {
    when(
      mockDataSource.sendEvent(
        userId: anyNamed('userId'),
        request: anyNamed('request'),
      ),
    ).thenAnswer((_) async {});

    await repository.markViewed(userId: 4, breedId: 15, suggestionRank: null);

    verify(
      mockDataSource.sendEvent(
        userId: 4,
        request: const ResultEventRequest(
          eventType: 'result_viewed',
          breedId: 15,
          suggestionRank: null,
        ),
      ),
    ).called(1);
    verifyNoMoreInteractions(mockDataSource);
    verifyZeroInteractions(mockExternalApiErrorLogger);
  });

  test('`markViewed` method: logs dio error and does not throw', () async {
    when(
      mockDataSource.sendEvent(
        userId: anyNamed('userId'),
        request: anyNamed('request'),
      ),
    ).thenThrow(dioException);

    await repository.markViewed(userId: 5, breedId: 16, suggestionRank: 2);

    verify(
      mockDataSource.sendEvent(
        userId: 5,
        request: const ResultEventRequest(
          eventType: 'result_viewed',
          breedId: 16,
          suggestionRank: 2,
        ),
      ),
    ).called(1);
    verify(
      mockExternalApiErrorLogger.logDioException(
        dioException,
        any,
        methodName: 'ResultRepositoryImpl.markViewed',
        details: anyNamed('details'),
      ),
    ).called(1);
  });
}
