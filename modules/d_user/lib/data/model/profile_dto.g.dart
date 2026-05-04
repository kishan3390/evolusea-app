// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => ProfileDto(
  id: json['id'] as String,
  accountId: json['accountId'] as String,
  username: json['username'] as String,
  countryCode: json['countryCode'] as String,
  belief: json['belief'] as String,
  biography: json['biography'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isPremium: json['isPremium'] as bool,
);

Map<String, dynamic> _$ProfileDtoToJson(ProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountId': instance.accountId,
      'username': instance.username,
      'countryCode': instance.countryCode,
      'belief': instance.belief,
      'biography': instance.biography,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isPremium': instance.isPremium,
    };
