import 'package:core/utils/error_handling/generic_error.dart';

sealed class GoogleSignInResult extends GenericError {
  const GoogleSignInResult();
}

class GoogleSignInCanceled extends GoogleSignInResult {
  const GoogleSignInCanceled();
}

class GoogleSignInFailed extends GoogleSignInResult {
  const GoogleSignInFailed();
}

class GenericGoogleSignInAuthenticationError extends GoogleSignInResult {
  final String message;

  const GenericGoogleSignInAuthenticationError({required this.message});
}
