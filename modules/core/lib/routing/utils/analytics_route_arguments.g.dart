// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_route_arguments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnalyticsRouteArguments _$AnalyticsRouteArgumentsFromJson(
  Map<String, dynamic> json,
) => AnalyticsRouteArguments(
  className: json['className'] as String?,
  eventName: json['eventName'] as String?,
  activityName: json['activityName'] as String?,
);

Map<String, dynamic> _$AnalyticsRouteArgumentsToJson(
  AnalyticsRouteArguments instance,
) => <String, dynamic>{
  if (instance.className case final value?) 'className': value,
  if (instance.eventName case final value?) 'eventName': value,
  if (instance.activityName case final value?) 'activityName': value,
};
