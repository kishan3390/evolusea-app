import 'package:equatable/equatable.dart';

class LoggedUserSession extends Equatable {
  final String email;
  final String id;
  final String token;
  final DateTime? tokenExpirationTime;
  final bool isEmailVerified;
  final bool isNewUser;

  const LoggedUserSession({
    required this.email,
    required this.id,
    required this.token,
    required this.tokenExpirationTime,
    required this.isEmailVerified,
    required this.isNewUser,
  });

  @override
  List<Object?> get props => <Object?>[
        email,
        id,
        token,
        tokenExpirationTime,
        isEmailVerified,
        isNewUser,
      ];

  LoggedUserSession copyWith({
    String? email,
    String? id,
    String? token,
    DateTime? tokenExpirationTime,
    bool? isEmailVerified,
    bool? isNewUser,
  }) =>
      LoggedUserSession(
        email: email ?? this.email,
        id: id ?? this.id,
        token: token ?? this.token,
        tokenExpirationTime: tokenExpirationTime ?? this.tokenExpirationTime,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        isNewUser: isNewUser ?? this.isNewUser,
      );
}
