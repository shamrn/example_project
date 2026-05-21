import 'package:example_project/features/main/result/domain/repositories/result_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultMarkViewedUseCase {
  const ResultMarkViewedUseCase({required ResultRepository repository})
    : _repository = repository;

  final ResultRepository _repository;

  Future<void> markViewed({
    required int userId,
    required int breedId,
    required int? suggestionRank,
  }) {
    return _repository.markViewed(
      userId: userId,
      breedId: breedId,
      suggestionRank: suggestionRank,
    );
  }
}
