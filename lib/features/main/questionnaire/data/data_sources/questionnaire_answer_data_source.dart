import 'package:dio/dio.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_answer_request.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_answer_submit_response.dart';
import 'package:example_project/features/main/questionnaire/data/models/questionnaire_session_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'questionnaire_answer_data_source.g.dart';

@injectable
@RestApi()
abstract class QuestionnaireAnswerDataSource {
  @factoryMethod
  factory QuestionnaireAnswerDataSource(Dio dio) =
      _QuestionnaireAnswerDataSource;

  @POST('api/v1/questionnaire/users/{user_id}/answers')
  Future<QuestionnaireAnswerSubmitResponse> sendAnswer(
    @Path('user_id') int userId,
    @Body() QuestionnaireAnswerRequest request, {
    @Query('locale') String locale = 'ru',
  });

  @POST('api/v1/questionnaire/users/{user_id}/questions/{question_id}/skip')
  Future<QuestionnaireSessionResponse> skipQuestion(
    @Path('user_id') int userId,
    @Path('question_id') int questionId, {
    @Query('locale') String locale = 'ru',
  });
}
