// ignore_for_file: invalid_annotation_target

import 'package:example_project/common/env/environment_config_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'environment_config.freezed.dart';

part 'environment_config.g.dart';

@Freezed(toJson: false)
abstract class EnvironmentConfig with _$EnvironmentConfig {
  @JsonSerializable(
    fieldRename: FieldRename.screamingSnake,
    createToJson: false,
  )
  const factory EnvironmentConfig({
    // Base
    required EnvironmentConfigType environmentType,
    required String baseUrl,
  }) = _EnvironmentConfig;

  factory EnvironmentConfig.fromJson(Map<String, dynamic> json) =>
      _$EnvironmentConfigFromJson(json);
}
