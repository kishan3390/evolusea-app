// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'in_app_notification_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InAppNotificationDataDto _$InAppNotificationDataDtoFromJson(
  Map<String, dynamic> json,
) => InAppNotificationDataDto(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  date: json['date'] as String,
  type: json['type'] as String,
);

Map<String, dynamic> _$InAppNotificationDataDtoToJson(
  InAppNotificationDataDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'date': instance.date,
  'type': instance.type,
};
