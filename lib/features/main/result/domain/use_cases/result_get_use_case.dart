import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/result/domain/models/result_compatibility_entity.dart';
import 'package:example_project/features/main/result/domain/models/result_errors.dart';
import 'package:example_project/features/main/result/domain/repositories/result_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultGetUseCase {
  const ResultGetUseCase({required ResultRepository repository})
    : _repository = repository;

  final ResultRepository _repository;

  Future<Result<ResultErrors, ResultCompatibilityEntity>> getResult({
    required int userId,
  }) {
    return _repository.getResult(userId: userId);
  }
}
