import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';

abstract interface class ResultRepository {
  Future<Result<ResultErrors, ResultCompatibilityEntity>> getResult({
    required int userId,
  });

  Future<void> markViewed({
    required int userId,
    required int breedId,
    required int? suggestionRank,
  });
}
