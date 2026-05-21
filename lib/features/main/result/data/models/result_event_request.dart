import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_event_request.freezed.dart';
part 'result_event_request.g.dart';

@freezed
abstract class ResultEventRequest with _$ResultEventRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResultEventRequest({
    required String eventType,
    required int breedId,
    required int? suggestionRank,
  }) = _ResultEventRequest;

  factory ResultEventRequest.fromJson(Map<String, dynamic> json) =>
      _$ResultEventRequestFromJson(json);
}
