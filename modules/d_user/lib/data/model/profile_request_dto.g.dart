// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileRequestDto _$ProfileRequestDtoFromJson(Map<String, dynamic> json) =>
    ProfileRequestDto(
      username: json['username'] as String,
      belief: json['belief'] as String,
      countryCode: json['countryCode'] as String,
      biography: json['biography'] as String?,
      language: json['language'] as String,
    );

Map<String, dynamic> _$ProfileRequestDtoToJson(ProfileRequestDto instance) =>
    <String, dynamic>{
      'username': instance.username,
      'belief': instance.belief,
      'countryCode': instance.countryCode,
      'biography': instance.biography,
      'language': instance.language,
    };
