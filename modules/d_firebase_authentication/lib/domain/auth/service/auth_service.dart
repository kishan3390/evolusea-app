import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/apple_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/change_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/google_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_credentials_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:flutter/foundation.dart';

abstract class AuthService {
  Future<Either<EmailAndPasswordAuthenticationError, LoggedUserSession>> logInByEmail(
    EmailPasswordCredentials credentials,
  );

  Future<Either<EmailAndPasswordAuthenticationError, LoggedUserSession>> registerByEmail(
    EmailPasswordCredentials credentials,
  );

  Future<Either<FirebaseError, void>> logout();

  Future<Either<ReauthenticateWithCredentialError, void>> reauthenticate(String password);

  Future<Either<ReauthenticateWithProviderError, void>> reauthenticateWithProvider();

  Future<Either<FirebaseError, void>> reloadCurrentUser();

  Future<Either<ResetPasswordError, void>> sendResetPasswordEmail(String email);

  Future<Either<GenericError, void>> deleteAccount();

  void notifySessionExpired();

  Future<Either<FirebaseError, void>> sendVerificationEmail();

  Stream<SessionExpiredEvent> get sessionExpiredStream;

  Future<Either<FirebaseError, void>> refreshToken();

  LoggedUser? get currentUser;

  Future<Either<ChangePasswordError, void>> changePassword({required String newPassword});

  Stream<LoggedUser?> get authStateStream;

  void setForgotPasswordEmail(String email);

  String? getForgotPasswordEmail();

  Future<Either<GoogleSignInResult, LoggedUserSession>> signInWithGoogle();

  Future<Either<AppleSignInError, LoggedUserSession>> signInWithApple();

  Duration getRemainingTimeToResendEmail();

  Future<Either<HttpError, Account>> accountSync();


  @protected
  void dispose();
}

enum SessionExpiredEvent { sessionExpired }
