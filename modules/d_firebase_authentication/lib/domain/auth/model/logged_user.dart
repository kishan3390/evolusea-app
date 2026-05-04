import 'package:equatable/equatable.dart';

sealed class LoggedUser extends Equatable {
  final String id;
  final bool isNewUser;

  const LoggedUser({
    required this.id,
    required this.isNewUser,
  });

  @override
  List<Object?> get props => <Object?>[id, isNewUser];
}

class EmailLoggedUser extends LoggedUser {
  final String email;
  final bool emailVerified;

  const EmailLoggedUser({
    required super.id,
    required super.isNewUser,
    required this.email,
    required this.emailVerified,
  });

  @override
  List<Object?> get props => <Object?>[
        email,
        emailVerified,
        ...super.props,
      ];
}

class AppleLoggedUser extends LoggedUser {
  final String email;
  final bool emailVerified;

  const AppleLoggedUser({
    required super.id,
    required super.isNewUser,
    required this.email,
    required this.emailVerified,
  });

  @override
  List<Object?> get props => <Object?>[
        email,
        emailVerified,
        ...super.props,
      ];
}

class GoogleLoggedUser extends LoggedUser {
  final String email;
  final bool emailVerified;

  const GoogleLoggedUser({
    required super.id,
    required super.isNewUser,
    required this.email,
    required this.emailVerified,
  });

  @override
  List<Object?> get props => <Object?>[
        email,
        emailVerified,
        ...super.props,
      ];
}
