import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/domain/repositories/result_repository.dart';
import 'package:example_project/features/main/result/domain/use_cases/result_get_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'result_get_use_case_test.mocks.dart';

@GenerateMocks([ResultRepository])
void main() {
  late MockResultRepository mockRepository;
  late ResultGetUseCase useCase;

  const compatibility = ResultCompatibilityEntity(
    breedId: 10,
    breedName: 'test name',
    imageUrl: 'test url',
    score: 91,
    summary: 'test summary.',
    requirementHighlights: ['test highlight'],
    refusal: null,
    suggestions: [],
  );

  const serverError = ResultErrors(
    isServerError: true,
    serverMessage: 'Server failed',
  );

  const successResult = Success<ResultErrors, ResultCompatibilityEntity>(
    compatibility,
  );

  const errorResult = Error<ResultErrors, ResultCompatibilityEntity>(
    serverError,
  );

  setUp(() {
    mockRepository = MockResultRepository();
    useCase = ResultGetUseCase(repository: mockRepository);

    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      successResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(errorResult);
  });

  test('`getResult` method: returns Success from repository', () async {
    when(
      mockRepository.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) async => successResult);

    final result = await useCase.getResult(userId: 1);

    expect(result, isA<Success<ResultErrors, ResultCompatibilityEntity>>());
    result.fold(
      (_) => fail('Expected Success, got Error'),
      (entity) => expect(entity, compatibility),
    );

    verify(mockRepository.getResult(userId: 1)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('`getResult` method: returns Error from repository', () async {
    when(
      mockRepository.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) async => errorResult);

    final result = await useCase.getResult(userId: 2);

    expect(result, isA<Error<ResultErrors, ResultCompatibilityEntity>>());
    result.fold(
      (error) => expect(error, serverError),
      (_) => fail('Expected Error, got Success'),
    );

    verify(mockRepository.getResult(userId: 2)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
