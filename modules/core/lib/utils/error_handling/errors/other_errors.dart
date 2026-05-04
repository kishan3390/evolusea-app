import 'package:core/utils/error_handling/generic_error.dart';

/// Error that occurs when a platform-specific operation fails.
class PlatformError extends GenericError {
  final String? message;

  const PlatformError({this.message});
}

/// Error that occurs when an OpenStore library operation fails.
class OpenStoreError extends GenericError {
  final String? message;

  const OpenStoreError({this.message});
}

class FirebaseError extends GenericError {
  final String? message;

  const FirebaseError({this.message});
}
