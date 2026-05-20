import 'package:dio/dio.dart';

class RetryRequestHelper<T> {
  const RetryRequestHelper({required int attempts, required Duration lastDelay})
    : _attempts = attempts,
      _lastDelay = lastDelay;

  final int _attempts;
  final Duration _lastDelay;

  Future<T> run(Future<T> Function() request) async {
    DioException? lastDioException;

    for (var attempt = 0; attempt < _attempts; attempt++) {
      try {
        return await request();
      } on DioException catch (exception) {
        lastDioException = exception;

        if (attempt == _attempts - 1) {
          rethrow;
        }

        if (attempt == _attempts - 2) {
          await Future<void>.delayed(_lastDelay);
        }
      }
    }

    throw lastDioException ??
        DioException(
          requestOptions: RequestOptions(),
          message: 'Request failed',
        );
  }
}
