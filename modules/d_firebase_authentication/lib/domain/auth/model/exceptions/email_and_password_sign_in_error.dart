import 'package:d_firebase_authentication/domain/auth/model/exceptions/firebase_auth_error.dart';

sealed class EmailAndPasswordAuthenticationError extends FirebaseAuthError {
  const EmailAndPasswordAuthenticationError();
}

class InvalidEmail extends EmailAndPasswordAuthenticationError {
  const InvalidEmail();
}

class UserDisabled extends EmailAndPasswordAuthenticationError {
  const UserDisabled();
}

class UserNotFound extends EmailAndPasswordAuthenticationError {
  const UserNotFound();
}

class WrongPassword extends EmailAndPasswordAuthenticationError {
  const WrongPassword();
}

class TooManyRequests extends EmailAndPasswordAuthenticationError {
  const TooManyRequests();
}

class UserTokenExpired extends EmailAndPasswordAuthenticationError {
  const UserTokenExpired();
}

class NetworkRequestFailed extends EmailAndPasswordAuthenticationError {
  const NetworkRequestFailed();
}

class OperationNotAllowed extends EmailAndPasswordAuthenticationError {
  const OperationNotAllowed();
}

class UserMismatch extends EmailAndPasswordAuthenticationError {
  const UserMismatch();
}

class InvalidCredentials extends EmailAndPasswordAuthenticationError {
  const InvalidCredentials();
}

class EmailTaken extends EmailAndPasswordAuthenticationError {
  const EmailTaken();
}

class GenericAuthenticationError extends EmailAndPasswordAuthenticationError {
  final String message;

  const GenericAuthenticationError({required this.message});
}
