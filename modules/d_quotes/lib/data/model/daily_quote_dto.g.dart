// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_quote_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyQuoteDto _$DailyQuoteDtoFromJson(Map<String, dynamic> json) =>
    DailyQuoteDto(
      id: json['id'] as String,
      date: json['date'] as String,
      userProfileId: json['userProfileId'] as String,
      language: json['language'] as String,
      belief: json['belief'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$DailyQuoteDtoToJson(DailyQuoteDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'userProfileId': instance.userProfileId,
      'language': instance.language,
      'belief': instance.belief,
      'content': instance.content,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
