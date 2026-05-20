import 'package:dio/dio.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_dynamic_options_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'questionnaire_dynamic_options_data_source.g.dart';

@injectable
@RestApi()
abstract class QuestionnaireDynamicOptionsDataSource {
  @factoryMethod
  factory QuestionnaireDynamicOptionsDataSource(Dio dio) =
      _QuestionnaireDynamicOptionsDataSource;

  @GET('api/v1/questionnaire/users/{user_id}/questions/{question_id}/options')
  Future<QuestionnaireDynamicOptionsResponse> getOptions({
    @Path('user_id') required int userId,
    @Path('question_id') required int questionId,
    @Query('q') required String query,
    @Query('limit') int limit = 20,
    @Query('locale') String locale = 'ru',
  });
}
