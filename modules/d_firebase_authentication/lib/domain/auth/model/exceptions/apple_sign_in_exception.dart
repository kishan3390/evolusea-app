import 'package:core/utils/error_handling/generic_error.dart';

sealed class AppleSignInError extends GenericError {
  const AppleSignInError();
}

class AppleSignInUserDisabled extends AppleSignInError {
  const AppleSignInUserDisabled();
}

class AppleSignInCanceled extends AppleSignInError {
  const AppleSignInCanceled();
}

class GenericAppleSignInAuthenticationError extends AppleSignInError {
  final String message;

  const GenericAppleSignInAuthenticationError({required this.message});
}
