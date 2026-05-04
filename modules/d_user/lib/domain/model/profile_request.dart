import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:d_user/data/model/profile_request_dto.dart';
import 'package:equatable/equatable.dart';

class ProfileRequest extends Equatable {
  final String username;
  final BeliefSystem belief;
  final CountryCode countryCode;
  final String? biography;

  const ProfileRequest({
    required this.username,
    required this.belief,
    required this.countryCode,
    required this.biography,
  });

  @override
  List<Object?> get props => <Object?>[username, belief, countryCode, biography];
}

extension PersonalDetailsMapper on ProfileRequest {
  ProfileRequestDto toDto(String language) => ProfileRequestDto(
    username: username,
    belief: belief.value,
    countryCode: countryCode.code,
    biography: biography,
    language: language,
  );
}
