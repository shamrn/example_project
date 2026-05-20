import 'package:dio/dio.dart';
import 'package:example_project/common/env/environment_config.dart';
import 'package:example_project/common/env/environment_config_initializer.dart';
import 'package:example_project/common/routing/app_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class InjectorModule {
  @singleton
  EnvironmentConfig get environmentConfig => initEnvironmentConfig();

  @singleton
  AppRouter get appRouter => AppRouter();

  @singleton
  Dio dio(EnvironmentConfig config) =>
      Dio(BaseOptions(baseUrl: environmentConfig.baseUrl));
}
