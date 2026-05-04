import 'package:core/utils/error_handling/generic_error.dart';

sealed class ReauthenticateWithProviderError implements GenericError {
  const ReauthenticateWithProviderError();
}

class ReauthenticationCanceled extends ReauthenticateWithProviderError {
  const ReauthenticationCanceled();
}

class ReauthenticationFailure extends ReauthenticateWithProviderError {
  const ReauthenticationFailure();
}

class UserMismatch extends ReauthenticateWithProviderError {
  const UserMismatch();
}

class UserNotFound extends ReauthenticateWithProviderError {
  const UserNotFound();
}
