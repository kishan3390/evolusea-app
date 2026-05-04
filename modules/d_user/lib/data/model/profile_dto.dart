import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_dto.g.dart';

@JsonSerializable()
class ProfileDto {
  final String id;
  final String accountId;
  final String username;
  final String countryCode;
  final String belief;
  final String? biography;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPremium;

  const ProfileDto({
    required this.id,
    required this.accountId,
    required this.username,
    required this.countryCode,
    required this.belief,
    required this.biography,
    required this.createdAt,
    required this.updatedAt,
    required this.isPremium,
  });

  factory ProfileDto.fromJson(Map<String, dynamic> json) => _$ProfileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);
}

extension ProfileDtoMapper on ProfileDto {
  Profile toDomain() => Profile(
    id: id,
    accountId: accountId,
    username: username,
    countryCode: CountryCode.fromCode(countryCode),
    belief: BeliefSystem.fromString(belief),
    biography: biography,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isPremium: isPremium,
  );
}
