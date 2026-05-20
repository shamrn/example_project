import 'package:dio/dio.dart';

class ApiDioExceptionHelper {
  const ApiDioExceptionHelper._();

  static bool isNoInternetError(DioException exception) {
    return exception.type == DioExceptionType.connectionError ||
        exception.type == DioExceptionType.connectionTimeout ||
        exception.type == DioExceptionType.receiveTimeout ||
        exception.type == DioExceptionType.sendTimeout;
  }
}
