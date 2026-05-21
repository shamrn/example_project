import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_page_arguments.freezed.dart';

@freezed
abstract class ResultPageArguments with _$ResultPageArguments {
  const factory ResultPageArguments({required int userId}) =
      _ResultPageArguments;
}
