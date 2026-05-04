import 'package:d_firebase_authentication/domain/auth/model/exceptions/firebase_auth_error.dart';

sealed class ChangePasswordError extends FirebaseAuthError {
  const ChangePasswordError();
}

class WeakPassword extends ChangePasswordError {
  const WeakPassword();
}

class RequiresRecentLogin extends ChangePasswordError {
  const RequiresRecentLogin();
}
