import 'dart:async';

import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/common/arguments/result_page_arguments.dart';
import 'package:example_project/features/main/common/domain/repositories/questionnaire_local_session_repository.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_suggestion_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/domain/use_cases/result_get_use_case.dart';
import 'package:example_project/features/main/result/domain/use_cases/result_mark_viewed_use_case.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_cubit.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_effect.dart';
import 'package:example_project/features/main/result/presentation/bloc/result_state.dart';
import 'package:example_project/features/main/result/presentation/models/result_recommendation_ui.dart';
import 'package:example_project/features/main/result/presentation/models/result_refusal_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'result_cubit_test.mocks.dart';

@GenerateMocks([
  ResultGetUseCase,
  ResultMarkViewedUseCase,
  QuestionnaireLocalSessionRepository,
])
void main() {
  late MockResultGetUseCase getUseCase;
  late MockResultMarkViewedUseCase markViewedUseCase;
  late MockQuestionnaireLocalSessionRepository sessionLocalRepository;

  const arguments = ResultPageArguments(userId: 100);

  const suggestion = ResultCompatibilitySuggestionEntity(
    breedId: 11,
    breedName: 'test suggestion name',
    imageUrl: 'test suggestion url',
    score: 82,
    summary: 'test suggestion summary.',
    note: 'test note',
    requirementHighlights: ['test suggestion highlight'],
  );

  const compatibility = ResultCompatibilityEntity(
    breedId: 10,
    breedName: 'test name',
    imageUrl: 'test url',
    score: 91,
    summary: 'test summary.',
    requirementHighlights: ['test highlight'],
    refusal: null,
    suggestions: [suggestion],
  );

  const refusalCompatibility = ResultCompatibilityEntity(
    breedId: null,
    breedName: null,
    imageUrl: null,
    score: 0,
    summary: 'test refusal summary.',
    requirementHighlights: [],
    refusal: ResultCompatibilityRefusalEntity(
      title: 'test refusal title',
      externalMessage: 'test refusal message.',
    ),
    suggestions: [],
  );

  const emptyCompatibility = ResultCompatibilityEntity(
    breedId: null,
    breedName: null,
    imageUrl: null,
    score: 0,
    summary: null,
    requirementHighlights: [],
    refusal: null,
    suggestions: [],
  );

  const serverError = ResultErrors(
    isServerError: true,
    serverMessage: 'Server failed',
  );

  const noInternetError = ResultErrors(
    isNoInternetError: true,
    serverMessage: 'No internet',
  );

  const unknownError = ResultErrors(isUnknownError: true);

  const successResult = Success<ResultErrors, ResultCompatibilityEntity>(
    compatibility,
  );

  const refusalSuccessResult = Success<ResultErrors, ResultCompatibilityEntity>(
    refusalCompatibility,
  );

  const emptySuccessResult = Success<ResultErrors, ResultCompatibilityEntity>(
    emptyCompatibility,
  );

  const serverErrorResult = Error<ResultErrors, ResultCompatibilityEntity>(
    serverError,
  );

  const noInternetErrorResult = Error<ResultErrors, ResultCompatibilityEntity>(
    noInternetError,
  );

  const unknownErrorResult = Error<ResultErrors, ResultCompatibilityEntity>(
    unknownError,
  );

  final mainRecommendation = ResultRecommendationUi.fromMainOrNull(
    compatibility,
  );

  final alternativeRecommendation = ResultRecommendationUi.fromSuggestion(
    suggestion,
  );

  final refusalUi = ResultRefusalUi.fromEntity(refusalCompatibility);

  Future<void> flushMicrotasks() => pumpEventQueue(times: 50);

  Future<ResultState> waitForState(
    Stream<ResultState> stream,
    bool Function(ResultState state) predicate,
  ) async {
    final completer = Completer<ResultState>();
    late StreamSubscription<ResultState> subscription;

    subscription = stream.listen((state) {
      if (!completer.isCompleted && predicate(state)) {
        completer.complete(state);
        unawaited(subscription.cancel());
      }
    });

    return completer.future.timeout(const Duration(seconds: 2));
  }

  Future<ResultEffect> waitForEffect(
    Stream<ResultEffect> stream,
    bool Function(ResultEffect effect) predicate,
  ) async {
    final completer = Completer<ResultEffect>();
    late StreamSubscription<ResultEffect> subscription;

    subscription = stream.listen((effect) {
      if (!completer.isCompleted && predicate(effect)) {
        completer.complete(effect);
        unawaited(subscription.cancel());
      }
    });

    return completer.future.timeout(const Duration(seconds: 2));
  }

  ResultCubit createCubit() {
    return ResultCubit(
      arguments: arguments,
      getUseCase: getUseCase,
      markViewedUseCase: markViewedUseCase,
      sessionLocalRepository: sessionLocalRepository,
    );
  }

  setUp(() {
    getUseCase = MockResultGetUseCase();
    markViewedUseCase = MockResultMarkViewedUseCase();
    sessionLocalRepository = MockQuestionnaireLocalSessionRepository();

    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      successResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      refusalSuccessResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      emptySuccessResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      serverErrorResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      noInternetErrorResult,
    );
    provideDummy<Result<ResultErrors, ResultCompatibilityEntity>>(
      unknownErrorResult,
    );

    when(
      markViewedUseCase.markViewed(
        userId: anyNamed('userId'),
        breedId: anyNamed('breedId'),
        suggestionRank: anyNamed('suggestionRank'),
      ),
    ).thenAnswer((_) async {});

    when(sessionLocalRepository.clearSession()).thenAnswer((_) async {});
  });

  test(
    '`ResultState` constructor method: returns Success with default values',
    () {
      const state = ResultState();

      expect(state.isLoading, isTrue);
      expect(state.isEmpty, isFalse);
      expect(state.mainRecommendation, isNull);
      expect(state.refusal, isNull);
      expect(state.alternatives, isEmpty);
      expect(state.errors, isNull);
    },
  );

  test(
    '`onInit` method: returns Success with main recommendation and alternatives',
    () async {
      final resultCompleter =
          Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

      when(
        getUseCase.getResult(userId: anyNamed('userId')),
      ).thenAnswer((_) => resultCompleter.future);

      final cubit = createCubit();

      final loadedStateFuture = waitForState(
        cubit.stream,
        (state) =>
            state.isLoading == false &&
            state.mainRecommendation == mainRecommendation,
      );

      resultCompleter.complete(successResult);

      final loadedState = await loadedStateFuture;
      await flushMicrotasks();

      await cubit.close();

      expect(
        loadedState,
        ResultState(
          isLoading: false,
          mainRecommendation: mainRecommendation,
          alternatives: [alternativeRecommendation],
        ),
      );

      verify(getUseCase.getResult(userId: arguments.userId)).called(1);
      verify(
        markViewedUseCase.markViewed(
          userId: arguments.userId,
          breedId: compatibility.breedId!,
          suggestionRank: null,
        ),
      ).called(1);
      verifyZeroInteractions(sessionLocalRepository);
    },
  );

  test('`onInit` method: returns Success with refusal result', () async {
    final resultCompleter =
        Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

    when(
      getUseCase.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) => resultCompleter.future);

    final cubit = createCubit();

    final loadedStateFuture = waitForState(
      cubit.stream,
      (state) => state.isLoading == false && state.refusal == refusalUi,
    );

    resultCompleter.complete(refusalSuccessResult);

    final loadedState = await loadedStateFuture;
    await flushMicrotasks();

    await cubit.close();

    expect(loadedState, ResultState(isLoading: false, refusal: refusalUi));

    verify(getUseCase.getResult(userId: arguments.userId)).called(1);
    verifyZeroInteractions(markViewedUseCase);
    verifyZeroInteractions(sessionLocalRepository);
  });

  test(
    '`onInit` method: returns Success with empty state when result has no recommendation and no refusal',
    () async {
      final resultCompleter =
          Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

      when(
        getUseCase.getResult(userId: anyNamed('userId')),
      ).thenAnswer((_) => resultCompleter.future);

      final cubit = createCubit();

      final loadedStateFuture = waitForState(
        cubit.stream,
        (state) => state.isLoading == false && state.isEmpty == true,
      );

      resultCompleter.complete(emptySuccessResult);

      final loadedState = await loadedStateFuture;

      await cubit.close();

      expect(
        loadedState,
        const ResultState(
          isLoading: false,
          isEmpty: true,
          errors: ResultErrors(isEmptyError: true),
        ),
      );

      verify(getUseCase.getResult(userId: arguments.userId)).called(1);
      verifyZeroInteractions(markViewedUseCase);
      verifyZeroInteractions(sessionLocalRepository);
    },
  );

  test('`onInit` method: returns Error with serverError effect', () async {
    final resultCompleter =
        Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

    when(
      getUseCase.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) => resultCompleter.future);

    final cubit = createCubit();

    final effectFuture = waitForEffect(
      cubit.effects,
      (effect) => effect == const ResultEffect.serverError('Server failed'),
    );

    final errorStateFuture = waitForState(
      cubit.stream,
      (state) => state.isLoading == false && state.errors == serverError,
    );

    resultCompleter.complete(serverErrorResult);

    final effect = await effectFuture;
    final errorState = await errorStateFuture;

    await cubit.close();

    expect(effect, const ResultEffect.serverError('Server failed'));
    expect(
      errorState,
      const ResultState(isLoading: false, errors: serverError),
    );

    verify(getUseCase.getResult(userId: arguments.userId)).called(1);
    verifyZeroInteractions(markViewedUseCase);
    verifyZeroInteractions(sessionLocalRepository);
  });

  test('`onInit` method: returns Error with noInternetError effect', () async {
    final resultCompleter =
        Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

    when(
      getUseCase.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) => resultCompleter.future);

    final cubit = createCubit();

    final effectFuture = waitForEffect(
      cubit.effects,
      (effect) => effect == const ResultEffect.noInternetError(),
    );

    final errorStateFuture = waitForState(
      cubit.stream,
      (state) => state.isLoading == false && state.errors == noInternetError,
    );

    resultCompleter.complete(noInternetErrorResult);

    final effect = await effectFuture;
    final errorState = await errorStateFuture;

    await cubit.close();

    expect(effect, const ResultEffect.noInternetError());
    expect(
      errorState,
      const ResultState(isLoading: false, errors: noInternetError),
    );

    verify(getUseCase.getResult(userId: arguments.userId)).called(1);
    verifyZeroInteractions(markViewedUseCase);
    verifyZeroInteractions(sessionLocalRepository);
  });

  test('`onInit` method: returns Error with unknownError effect', () async {
    final resultCompleter =
        Completer<Result<ResultErrors, ResultCompatibilityEntity>>();

    when(
      getUseCase.getResult(userId: anyNamed('userId')),
    ).thenAnswer((_) => resultCompleter.future);

    final cubit = createCubit();

    final effectFuture = waitForEffect(
      cubit.effects,
      (effect) => effect == const ResultEffect.unknownError(),
    );

    final errorStateFuture = waitForState(
      cubit.stream,
      (state) => state.isLoading == false && state.errors == unknownError,
    );

    resultCompleter.complete(unknownErrorResult);

    final effect = await effectFuture;
    final errorState = await errorStateFuture;

    await cubit.close();

    expect(effect, const ResultEffect.unknownError());
    expect(
      errorState,
      const ResultState(isLoading: false, errors: unknownError),
    );

    verify(getUseCase.getResult(userId: arguments.userId)).called(1);
    verifyZeroInteractions(markViewedUseCase);
    verifyZeroInteractions(sessionLocalRepository);
  });

  test('`load` method: clears previous result before loading again', () async {
    var callIndex = 0;

    when(getUseCase.getResult(userId: anyNamed('userId'))).thenAnswer((_) {
      callIndex++;

      if (callIndex == 1) {
        return Future.value(successResult);
      }

      return Future.value(refusalSuccessResult);
    });

    final cubit = createCubit();

    final firstLoadedStateFuture = waitForState(
      cubit.stream,
      (state) =>
          state.isLoading == false &&
          state.mainRecommendation == mainRecommendation,
    );

    await firstLoadedStateFuture;

    final loadingStateFuture = waitForState(
      cubit.stream,
      (state) =>
          state.isLoading == true &&
          state.mainRecommendation == null &&
          state.refusal == null &&
          state.alternatives.isEmpty,
    );

    final secondLoadedStateFuture = waitForState(
      cubit.stream,
      (state) => state.isLoading == false && state.refusal == refusalUi,
    );

    unawaited(cubit.load());

    final loadingState = await loadingStateFuture;
    final secondLoadedState = await secondLoadedStateFuture;

    await cubit.close();

    expect(loadingState, const ResultState());
    expect(
      secondLoadedState,
      ResultState(isLoading: false, refusal: refusalUi),
    );

    verify(getUseCase.getResult(userId: arguments.userId)).called(2);
  });

  test(
    '`restartQuestionnaire` method: clears local session and emits restartQuestionnaire effect',
    () async {
      when(
        getUseCase.getResult(userId: anyNamed('userId')),
      ).thenAnswer((_) async => successResult);

      final cubit = createCubit();

      await flushMicrotasks();

      final effectFuture = waitForEffect(
        cubit.effects,
        (effect) => effect == const ResultEffect.restartQuestionnaire(),
      );

      await cubit.restartQuestionnaire();

      final effect = await effectFuture;

      await cubit.close();

      expect(effect, const ResultEffect.restartQuestionnaire());

      verify(sessionLocalRepository.clearSession()).called(1);
    },
  );
}
