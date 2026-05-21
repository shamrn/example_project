import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/presentation/models/result_recommendation_ui.dart';
import 'package:example_project/features/main/result/presentation/models/result_refusal_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_state.freezed.dart';

@freezed
abstract class ResultState with _$ResultState {
  const factory ResultState({
    @Default(true) bool isLoading,
    @Default(false) bool isEmpty,
    ResultRecommendationUi? mainRecommendation,
    ResultRefusalUi? refusal,
    @Default([]) List<ResultRecommendationUi> alternatives,
    ResultErrors? errors,
  }) = _ResultState;
}
