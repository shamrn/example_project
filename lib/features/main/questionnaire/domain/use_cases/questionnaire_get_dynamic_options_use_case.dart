import 'package:example_project/features/common/models/domain/result.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_dynamic_option_entity.dart';
import 'package:example_project/features/main/questionnaire/domain/models/questionnaire_errors.dart';
import 'package:example_project/features/main/questionnaire/domain/repositories/questionnaire_dynamic_options_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionnaireGetDynamicOptionsUseCase {
  const QuestionnaireGetDynamicOptionsUseCase({
    required QuestionnaireDynamicOptionsRepository dynamicOptionsRepository,
  }) : _dynamicOptionsRepository = dynamicOptionsRepository;

  final QuestionnaireDynamicOptionsRepository _dynamicOptionsRepository;

  Future<Result<QuestionnaireErrors, List<QuestionnaireDynamicOptionEntity>>>
  getOptions({
    required int userId,
    required int questionId,
    required String query,
  }) {
    return _dynamicOptionsRepository.getOptions(
      userId: userId,
      questionId: questionId,
      query: query,
    );
  }
}
