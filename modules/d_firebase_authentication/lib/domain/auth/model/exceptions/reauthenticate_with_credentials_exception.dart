import 'package:d_firebase_authentication/domain/auth/model/exceptions/firebase_auth_error.dart';

sealed class ReauthenticateWithCredentialError extends FirebaseAuthError {
  const ReauthenticateWithCredentialError();
}

class InvalidEmail extends ReauthenticateWithCredentialError {
  const InvalidEmail();
}

class UserNotFound extends ReauthenticateWithCredentialError {
  const UserNotFound();
}

class UserMismatch extends ReauthenticateWithCredentialError {
  const UserMismatch();
}

class WrongPassword extends ReauthenticateWithCredentialError {
  const WrongPassword();
}

class InvalidCredentials extends ReauthenticateWithCredentialError {
  const InvalidCredentials();
}

class TooManyRequests extends ReauthenticateWithCredentialError {
  const TooManyRequests();
}

class GenericAuthenticationError extends ReauthenticateWithCredentialError {
  final String message;

  const GenericAuthenticationError({required this.message});
}
