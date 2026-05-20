import 'package:awesome_dio_interceptor/awesome_dio_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:example_project/common/di/injector_initializer.dart';

void configureDio() {
  getIt<Dio>().interceptors.addAll([
    AwesomeDioInterceptor(logRequestTimeout: false),
  ]);
}
