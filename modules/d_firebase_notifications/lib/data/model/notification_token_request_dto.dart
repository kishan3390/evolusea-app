import 'package:json_annotation/json_annotation.dart';

part 'notification_token_request_dto.g.dart';

@JsonSerializable(createFactory: false)
class NotificationTokenRequestDto {
  final String token;

  NotificationTokenRequestDto(this.token);

  Map<String, dynamic> toJson() => _$NotificationTokenRequestDtoToJson(this);
}