import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String id;
  final String accountId;
  final String username;
  final CountryCode countryCode;
  final BeliefSystem belief;
  final String? biography;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPremium;

  const Profile({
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

  @override
  List<Object?> get props => <Object?>[
    id,
    accountId,
    username,
    countryCode,
    belief,
    biography,
    createdAt,
    updatedAt,
    isPremium,
  ];

  Profile copyWith({
    bool? isPremium,
    String? username,
    CountryCode? countryCode,
    BeliefSystem? belief,
    String? biography,
  }) => Profile(
    id: id,
    accountId: accountId,
    username: username ?? this.username,
    countryCode: countryCode ?? this.countryCode,
    belief: belief ?? this.belief,
    biography: biography ?? this.biography,
    isPremium: isPremium ?? this.isPremium,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
