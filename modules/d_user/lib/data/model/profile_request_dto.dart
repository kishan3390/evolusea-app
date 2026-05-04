import 'package:json_annotation/json_annotation.dart';

part 'profile_request_dto.g.dart';

@JsonSerializable()
class ProfileRequestDto {
  final String username;
  final String belief;
  final String countryCode;
  final String? biography;
  final String language;

  const ProfileRequestDto({
    required this.username,
    required this.belief,
    required this.countryCode,
    required this.biography,
    required this.language,
  });

  factory ProfileRequestDto.fromJson(Map<String, dynamic> json) => _$ProfileRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileRequestDtoToJson(this);
}
