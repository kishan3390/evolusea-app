import 'package:d_in_app_notifications/domain/model/in_app_notification_data.dart';
import 'package:d_in_app_notifications/domain/model/in_app_notification_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'in_app_notification_data_dto.g.dart';

@JsonSerializable()
class InAppNotificationDataDto {
  final String id;
  final String title;
  final String description;
  final String date;
  final String type;

  const InAppNotificationDataDto({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.type,
  });

  factory InAppNotificationDataDto.fromJson(Map<String, dynamic> json) => _$InAppNotificationDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$InAppNotificationDataDtoToJson(this);
}

extension InAppNotificationDataDtoMapper on InAppNotificationDataDto {
  InAppNotificationData toDomain() => InAppNotificationData(
    id: id,
    title: title,
    description: description,
    createdAt: DateTime.parse(date),
    type: InAppNotificationType.fromString(type),
  );
}
