import 'package:d_firebase_authentication/domain/auth/model/exceptions/firebase_auth_error.dart';

sealed class ResetPasswordError extends FirebaseAuthError {
  const ResetPasswordError();
}

class ResetPasswordEmailDelayError extends ResetPasswordError {
  const ResetPasswordEmailDelayError();
}

class InvalidEmail extends ResetPasswordError {
  const InvalidEmail();
}

class UserNotFound extends ResetPasswordError {
  const UserNotFound();
}

class TooManyRequests extends ResetPasswordError {
  const TooManyRequests();
}

class NetworkRequestFailed extends ResetPasswordError {
  const NetworkRequestFailed();
}

class OperationNotAllowed extends ResetPasswordError {
  const OperationNotAllowed();
}
