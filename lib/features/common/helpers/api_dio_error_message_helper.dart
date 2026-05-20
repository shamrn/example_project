import 'package:dio/dio.dart';

class ApiDioErrorMessageHelper {
  const ApiDioErrorMessageHelper._();

  static String? getMessage(DioException exception) {
    final data = exception.response?.data;

    if (data is Map<String, dynamic>) {
      final detail = data['detail'];

      if (detail is String) return detail;

      if (detail is List && detail.isNotEmpty) {
        final firstDetail = detail.first;

        if (firstDetail is Map<String, dynamic>) {
          final detailMessage = firstDetail['msg'];

          if (detailMessage is String) return detailMessage;
        }
      }

      final message = data['message'];

      if (message is String) return message;
    }

    return exception.message;
  }
}
