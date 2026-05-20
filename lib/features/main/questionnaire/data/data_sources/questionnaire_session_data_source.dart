import 'package:dio/dio.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_session_response.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_start_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'questionnaire_session_data_source.g.dart';

@injectable
@RestApi()
abstract class QuestionnaireSessionDataSource {
  @factoryMethod
  factory QuestionnaireSessionDataSource(Dio dio) =
      _QuestionnaireSessionDataSource;

  @POST('api/v1/questionnaire/start')
  Future<QuestionnaireSessionResponse> start(
    @Body() QuestionnaireStartRequest request, {
    @Query('locale') String locale = 'ru',
  });

  @GET('api/v1/questionnaire/users/{user_id}/session')
  Future<QuestionnaireSessionResponse> getSession(
    @Path('user_id') int userId, {
    @Query('locale') String locale = 'ru',
  });

  @GET('api/v1/questionnaire/users/{user_id}/next-question')
  Future<QuestionnaireSessionResponse> getNextQuestion(
    @Path('user_id') int userId, {
    @Query('locale') String locale = 'ru',
  });
}
