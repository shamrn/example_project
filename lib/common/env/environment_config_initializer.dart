import 'package:example_project/common/env/environment_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

EnvironmentConfig initEnvironmentConfig() {
  return EnvironmentConfig.fromJson(dotenv.env);
}
