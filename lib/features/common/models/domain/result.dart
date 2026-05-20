// ignore_for_file: require_trailing_commas
// ignore_for_file: sort_constructors_first

import 'dart:async';

typedef Lazy<T> = T Function();

/// Represents a value of one of two possible types.
/// Instances of [Result] are result an instance of [Error] or [Success].
///
/// [Error] is used for "failure".
/// [Success] is used for "success".
sealed class Result<E, S> {
  const Result();

  /// Represents the error side of [Result] class which by convention is a "Failure".
  bool get isError => this is Error<E, S>;

  /// Represents the success side of [Result] class which by convention is a "Success"
  bool get isSuccess => this is Success<E, S>;

  /// Get [Error] value, may throw an exception when the value is [Success]
  E get error => fold<E>(
    (value) => value,
    (success) =>
        throw Exception('Illegal use. You should check isError before calling'),
  );

  /// Get [Success] value, may throw an exception when the value is [Error]
  S get success => fold<S>(
    (error) => throw Exception(
      'Illegal use. You should check isSuccess before calling',
    ),
    (value) => value,
  );

  /// Transform values of [Error] and [Success]
  Result<TL, TR> result<TL, TR>(
    TL Function(E error) fnL,
    TR Function(S success) fnR,
  );

  /// Transform value of [Success] when transformation may be finished with an error
  Result<E, TR> then<TR>(Result<E, TR> Function(S success) fnR);

  /// Transform value of [Success] when transformation may be finished with an error
  Future<Result<E, TR>> thenAsync<TR>(
    FutureOr<Result<E, TR>> Function(S success) fnR,
  );

  /// Transform value of [Error] when transformation may be finished with an [Success]
  Result<TL, S> thenError<TL>(Result<TL, S> Function(E error) fnL);

  /// Transform value of [Error] when transformation may be finished with an [Success]
  Future<Result<TL, S>> thenErrorAsync<TL>(
    FutureOr<Result<TL, S>> Function(E error) fnL,
  );

  /// Transform value of [Success]
  Result<E, TR> map<TR>(TR Function(S success) fnR);

  /// Transform value of [Error]
  Result<TL, S> mapError<TL>(TL Function(E error) fnL);

  /// Transform value of [Success]
  Future<Result<E, TR>> mapAsync<TR>(FutureOr<TR> Function(S success) fnR);

  /// Transform value of [Error]
  Future<Result<TL, S>> mapErrorAsync<TL>(FutureOr<TL> Function(E error) fnL);

  /// Fold [Error] and [Success] into the value of one type
  T fold<T>(T Function(E error) fnL, T Function(S success) fnR);

  /// Swap [Error] and [Success]
  Result<S, E> swap() => fold(Success.new, Error.new);

  /// Constructs a new [Result] from a function that might throw
  static Result<L, R> tryCatch<L, R, Err extends Object>(
    L Function(Err err) onError,
    R Function() fnR,
  ) {
    try {
      return Success(fnR());
    } on Err catch (e) {
      return Error(onError(e));
    }
  }

  /// Constructs a new [Result] from a function that might throw
  ///
  /// simplified version of [Result.tryCatch]
  ///
  /// ```dart
  /// final fileOrError = Result.tryExcept<FileError>(() => /* maybe throw */);
  /// ```
  static Result<Err, R> tryExcept<Err extends Object, R>(R Function() fnR) {
    try {
      return Success(fnR());
    } on Err catch (e) {
      return Error(e);
    }
  }

  /// If the condition is true then return [successValue] in [Success] else [errorValue] in [Error]
  static Result<L, R> cond<L, R>(bool test, L errorValue, R successValue) =>
      test ? Success(successValue) : Error(errorValue);

  /// If the condition is true then return [successValue] in [Success] else [errorValue] in [Error]
  static Result<L, R> condLazy<L, R>(
    bool test,
    Lazy<L> errorValue,
    Lazy<R> successValue,
  ) => test ? Success(successValue()) : Error(errorValue());
}

/// Used for "failure"
class Error<L, R> extends Result<L, R> {
  final L value;

  const Error(this.value);

  @override
  Result<TL, TR> result<TL, TR>(
    TL Function(L error) fnL,
    TR Function(R success) fnR,
  ) {
    return Error<TL, TR>(fnL(value));
  }

  @override
  Result<L, TR> then<TR>(Result<L, TR> Function(R success) fnR) {
    return Error<L, TR>(value);
  }

  @override
  Future<Result<L, TR>> thenAsync<TR>(
    FutureOr<Result<L, TR>> Function(R success) fnR,
  ) {
    return Future.value(Error<L, TR>(value));
  }

  @override
  Result<TL, R> thenError<TL>(Result<TL, R> Function(L error) fnL) {
    return fnL(value);
  }

  @override
  Future<Result<TL, R>> thenErrorAsync<TL>(
    FutureOr<Result<TL, R>> Function(L error) fnL,
  ) {
    return Future.value(fnL(value));
  }

  @override
  Result<L, TR> map<TR>(TR Function(R success) fnR) {
    return Error<L, TR>(value);
  }

  @override
  Result<TL, R> mapError<TL>(TL Function(L error) fnL) {
    return Error<TL, R>(fnL(value));
  }

  @override
  Future<Result<L, TR>> mapAsync<TR>(FutureOr<TR> Function(R success) fnR) {
    return Future.value(Error<L, TR>(value));
  }

  @override
  Future<Result<TL, R>> mapErrorAsync<TL>(FutureOr<TL> Function(L error) fnL) {
    return Future.value(fnL(value)).then(Error<TL, R>.new);
  }

  @override
  T fold<T>(T Function(L error) fnL, T Function(R success) fnR) {
    return fnL(value);
  }
}

/// Used for "success"
class Success<L, R> extends Result<L, R> {
  final R value;

  const Success(this.value);

  @override
  Result<TL, TR> result<TL, TR>(
    TL Function(L error) fnL,
    TR Function(R success) fnR,
  ) {
    return Success<TL, TR>(fnR(value));
  }

  @override
  Result<L, TR> then<TR>(Result<L, TR> Function(R success) fnR) {
    return fnR(value);
  }

  @override
  Future<Result<L, TR>> thenAsync<TR>(
    FutureOr<Result<L, TR>> Function(R success) fnR,
  ) {
    return Future.value(fnR(value));
  }

  @override
  Result<TL, R> thenError<TL>(Result<TL, R> Function(L error) fnL) {
    return Success<TL, R>(value);
  }

  @override
  Future<Result<TL, R>> thenErrorAsync<TL>(
    FutureOr<Result<TL, R>> Function(L error) fnL,
  ) {
    return Future.value(Success<TL, R>(value));
  }

  @override
  Result<L, TR> map<TR>(TR Function(R success) fnR) {
    return Success<L, TR>(fnR(value));
  }

  @override
  Result<TL, R> mapError<TL>(TL Function(L error) fnL) {
    return Success<TL, R>(value);
  }

  @override
  Future<Result<L, TR>> mapAsync<TR>(FutureOr<TR> Function(R success) fnR) {
    return Future.value(fnR(value)).then(Success<L, TR>.new);
  }

  @override
  Future<Result<TL, R>> mapErrorAsync<TL>(FutureOr<TL> Function(L error) fnL) {
    return Future.value(Success<TL, R>(value));
  }

  @override
  T fold<T>(T Function(L error) fnL, T Function(R success) fnR) {
    return fnR(value);
  }
}

/// Used instead of `void` as a return statement for a function
/// when no value is to be returned.
///
/// There is only one value of type [Unit].
final class Unit {
  const Unit._();
}

/// Used instead of `void` as a return statement for a function when
///  no value is to be returned.
const unit = Unit._();
