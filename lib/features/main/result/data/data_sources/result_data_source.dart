import 'package:dio/dio.dart';
import 'package:example_project/features/main/result/data/models/result_event_request.dart';
import 'package:example_project/features/main/result/data/models/result_session_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'result_data_source.g.dart';

@RestApi()
@injectable
abstract class ResultDataSource {
  @factoryMethod
  factory ResultDataSource(Dio dio) = _ResultDataSource;

  @GET('api/v1/questionnaire/users/{user_id}/session')
  Future<ResultSessionResponse> getSession({
    @Path('user_id') required int userId,
    @Query('locale') String locale = 'ru',
  });

  @POST('api/v1/questionnaire/users/{user_id}/events')
  Future<void> sendEvent({
    @Path('user_id') required int userId,
    @Body() required ResultEventRequest request,
  });
}
