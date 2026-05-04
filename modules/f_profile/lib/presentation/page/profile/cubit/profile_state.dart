import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:equatable/equatable.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => <Object>[];
}

class ProfileStateInitial extends ProfileState {
  const ProfileStateInitial();
}

class ProfileStateLoaded extends ProfileState {
  final LoggedUser loggedUser;
  final String email;
  final String username;
  final CountryCode countryCode;
  final BeliefSystem belief;
  final bool isPremium;

  const ProfileStateLoaded({
    required this.loggedUser,
    required this.email,
    required this.username,
    required this.countryCode,
    required this.belief,
    required this.isPremium,
  });

  @override
  List<Object?> get props => <Object?>[loggedUser, email, username, countryCode, belief, isPremium];
}
