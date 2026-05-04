import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_authentication/data/auth/data_source/authentication_api_data_source.dart';
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart';
import 'package:d_firebase_authentication/data/auth/mapper/firebase_user_mapper.dart';
import 'package:d_firebase_authentication/data/models/account_dto.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/apple_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/change_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/delete_account_error.dart'
    as delete_acc_exception;
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/google_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_credentials_exception.dart'
    as reauth_exception;
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart'
    as provider_reauth_exception;
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart'
    as reset_password_exception;
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';

const String _kEmailAppleScope = 'email';
const String _kNameAppleScope = 'name';

@LazySingleton(as: AuthService)
class AuthServiceImpl implements AuthService {
  final FirebaseAuth _firebaseAuth;
  final TokenStorageService _tokenStore;
  final ResendEmailTimeDataSource _resendEmailTimeDataSource;
  final GoogleSignIn _googleSignIn;
  final AuthenticationApiDataSource _authenticationApiDataSource;

  AuthServiceImpl(
    this._firebaseAuth,
    this._tokenStore,
    this._resendEmailTimeDataSource,
    this._googleSignIn,
    this._authenticationApiDataSource,
  );

  final StreamController<SessionExpiredEvent> _sessionExpiredStreamController =
      StreamController<SessionExpiredEvent>.broadcast();

  String? _forgotPasswordEmail;

  @override
  Future<Either<GenericError, void>> deleteAccount() async {
    final LoggedUser? loggedUser = currentUser;
    final User? firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser == null) {
      throw StateError('No current user to delete');
    }
    try {
      await _authenticationApiDataSource.deleteAccount();
      await firebaseUser.delete();
      if (loggedUser is GoogleLoggedUser) {
        await _googleSignIn.disconnect();
      }
      return const Success<GenericError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error deleting account');

      return Failure<GenericError, void>(_mapFirebaseAuthExceptionToDeleteAccountError(e));
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error deleting account');
      return Failure<GenericError, void>(e.handleException);
    }
  }

  @override
  Future<Either<EmailAndPasswordAuthenticationError, LoggedUserSession>> logInByEmail(
    EmailPasswordCredentials credentials,
  ) async {
    try {
      final UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: credentials.email,
        password: credentials.password,
      );
      final IdTokenResult idTokenResult = await userCredential.user!.getIdTokenResult(true);
      return Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(
        LoggedUserSession(
          email: userCredential.user!.email!,
          id: userCredential.user!.uid,
          token: idTokenResult.token!,
          tokenExpirationTime: idTokenResult.expirationTime,
          isEmailVerified: userCredential.user!.emailVerified,
          isNewUser: false,
        ),
      );
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error logging in with email');

      return Failure<EmailAndPasswordAuthenticationError, LoggedUserSession>(
        _mapFirebaseAuthExceptionToEmailAndPasswordLoginError(e),
      );
    }
  }

  @override
  Future<Either<FirebaseError, void>> logout() async {
    try {
      await Future.wait(<Future<void>>[
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
      return const Success<FirebaseError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      final String message = e.message ?? 'Error logging out';
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: message);

      return Failure<FirebaseError, void>(FirebaseError(message: message));
    }
  }

  @override
  Future<Either<FirebaseError, void>> refreshToken() async {
    try {
      if (currentUser == null) {
        throw StateError('No current user to refresh token');
      }

      final String? refreshToken = await _tokenStore.getTokenOrNull();
      if (refreshToken == null) {
        throw StateError('No token present in store');
      }

      final IdTokenResult? idToken = await _firebaseAuth.currentUser?.getIdTokenResult(true);
      await _tokenStore.saveToken(idToken!.token!, idToken.expirationTime);
      return const Success<FirebaseError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error refreshing token');

      return Failure<FirebaseError, void>(FirebaseError(message: e.message ?? 'Error refreshing token'));
    }
  }

  @override
  Future<Either<EmailAndPasswordAuthenticationError, LoggedUserSession>> registerByEmail(
    EmailPasswordCredentials credentials,
  ) async {
    try {
      final UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: credentials.email,
        password: credentials.password,
      );
      final IdTokenResult idTokenResult = await userCredential.user!.getIdTokenResult(true);

      return Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(
        LoggedUserSession(
          email: userCredential.user!.email!,
          id: userCredential.user!.uid,
          token: idTokenResult.token!,
          tokenExpirationTime: idTokenResult.expirationTime,
          isEmailVerified: userCredential.user!.emailVerified,
          isNewUser: true,
        ),
      );
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error registering with email');
      return Failure<EmailAndPasswordAuthenticationError, LoggedUserSession>(
        _mapFirebaseAuthExceptionToEmailAndPasswordRegisterError(e),
      );
    }
  }

  @override
  Future<Either<reauth_exception.ReauthenticateWithCredentialError, void>> reauthenticate(String password) async {
    try {
      final User? currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw StateError('No current user to reauthenticate');
      }
      final AuthCredential authCredential = EmailAuthProvider.credential(email: currentUser.email!, password: password);
      await currentUser.reauthenticateWithCredential(authCredential);
      return const Success<reauth_exception.ReauthenticateWithCredentialError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error reauthenticating with email',
      );

      return Failure<reauth_exception.ReauthenticateWithCredentialError, void>(
        _mapFirebaseAuthExceptionToReauthenticateWithCredentialError(e),
      );
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: 'Error reauthenticating with email',
      );

      return const Failure<reauth_exception.ReauthenticateWithCredentialError, void>(
        reauth_exception.GenericAuthenticationError(message: 'Error reauthenticating with email'),
      );
    }
  }

  @override
  Future<Either<provider_reauth_exception.ReauthenticateWithProviderError, void>> reauthenticateWithProvider() {
    final User? user = _firebaseAuth.currentUser;
    if (user == null) {
      throw StateError('No current user to reauthenticate');
    }
    if (currentUser is EmailLoggedUser) {
      throw StateError('Cannot reauthenticate with provider for email user');
    }
    return switch (currentUser!) {
      AppleLoggedUser() => _reauthenticateWithApple(),
      GoogleLoggedUser() => _reauthenticateWithGoogle(),
      _ => throw StateError('Reauthentication unhandled user type: $currentUser'),
    };
  }

  Future<Either<provider_reauth_exception.ReauthenticateWithProviderError, void>> _reauthenticateWithGoogle() async {
    try {
      final User user = _firebaseAuth.currentUser!;
      final GoogleSignInAccount? account = await _googleSignIn.signInSilently();
      if (account == null) {
        return const Failure<provider_reauth_exception.ReauthenticateWithProviderError, void>(
          provider_reauth_exception.ReauthenticationCanceled(),
        );
      }
      final GoogleSignInAuthentication googleAuth = await account.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await user.reauthenticateWithCredential(credential);
      return const Success<provider_reauth_exception.ReauthenticateWithProviderError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error reauthenticating with Google',
      );

      return Failure<provider_reauth_exception.ReauthenticateWithProviderError, void>(
        _mapFirebaseAuthExceptionToReauthWithProvider(e),
      );
    } on PlatformException catch (e) {
      switch (e.code) {
        case 'sign_in_failed':
          return const Failure<provider_reauth_exception.ReauthenticateWithProviderError, void>(
            provider_reauth_exception.ReauthenticationFailure(),
          );
        default:
          rethrow;
      }
    }
  }

  Future<Either<provider_reauth_exception.ReauthenticateWithProviderError, void>> _reauthenticateWithApple() async {
    try {
      final User user = _firebaseAuth.currentUser!;

      final AppleAuthProvider provider = AppleAuthProvider();
      await user.reauthenticateWithProvider(provider);
      return const Success<provider_reauth_exception.ReauthenticateWithProviderError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error reauthenticating with Apple',
      );

      return Failure<provider_reauth_exception.ReauthenticateWithProviderError, void>(
        _mapFirebaseAuthExceptionToReauthWithProvider(e),
      );
    }
  }

  @override
  Future<Either<FirebaseError, void>> reloadCurrentUser() async {
    try {
      await _firebaseAuth.currentUser?.reload();
      return const Success<FirebaseError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error reloading current user');

      return Failure<FirebaseError, void>(FirebaseError(message: e.message ?? 'Error reloading current user'));
    }
  }

  @override
  Future<Either<reset_password_exception.ResetPasswordError, void>> sendResetPasswordEmail(String email) async {
    if (_resendEmailTimeDataSource.getRemainingTimeToResendEmail() > Duration.zero && _forgotPasswordEmail == email) {
      return const Failure<reset_password_exception.ResetPasswordError, void>(
        reset_password_exception.ResetPasswordEmailDelayError(),
      );
    }

    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      _forgotPasswordEmail = email;
      return const Success<reset_password_exception.ResetPasswordError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error sending reset password email',
      );
      return Failure<reset_password_exception.ResetPasswordError, void>(
        _mapFirebaseAuthExceptionToResetPasswordError(e),
      );
    }
  }

  @override
  Future<Either<FirebaseError, void>> sendVerificationEmail() async {
    try {
      await _firebaseAuth.currentUser?.sendEmailVerification();
      return const Success<FirebaseError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error sending verification email');

      return Failure<FirebaseError, void>(FirebaseError(message: e.message ?? 'Error sending verification email'));
    }
  }

  @override
  void notifySessionExpired() => _sessionExpiredStreamController.add(SessionExpiredEvent.sessionExpired);

  @override
  Stream<SessionExpiredEvent> get sessionExpiredStream => _sessionExpiredStreamController.stream;

  @override
  LoggedUser? get currentUser => _firebaseAuth.currentUser?.toDomain();

  @override
  Future<Either<ChangePasswordError, void>> changePassword({required String newPassword}) async {
    try {
      await _firebaseAuth.currentUser!.updatePassword(newPassword);
      return const Success<ChangePasswordError, void>(null);
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error changing password');

      return Failure<ChangePasswordError, void>(_mapFirebaseAuthExceptionToChangePasswordError(e));
    }
  }

  @override
  Stream<LoggedUser?> get authStateStream => _firebaseAuth.authStateChanges().map((User? e) => e?.toDomain());

  @override
  Future<Either<GoogleSignInResult, LoggedUserSession>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) {
        return const Failure<GoogleSignInResult, LoggedUserSession>(
          GoogleSignInCanceled(),
        );
      }
      final GoogleSignInAuthentication googleAuth = await account.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final IdTokenResult? idTokenResult = await userCredential.user?.getIdTokenResult();
      if (idTokenResult == null) {
        await logout();
        throw StateError('No token result during sign in with Google');
      }
      return Success<GoogleSignInResult, LoggedUserSession>(
        LoggedUserSession(
          email: userCredential.user!.email!,
          id: userCredential.user!.uid,
          token: idTokenResult.token!,
          tokenExpirationTime: idTokenResult.expirationTime,
          isEmailVerified: userCredential.user!.emailVerified,
          isNewUser: userCredential.additionalUserInfo!.isNewUser,
        ),
      );
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error signing in with Google');

      return const Failure<GoogleSignInResult, LoggedUserSession>(
        GoogleSignInFailed(),
      );
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: 'Error signing in with Google');

      return const Failure<GoogleSignInResult, LoggedUserSession>(
        GoogleSignInFailed(),
      );
    }
  }

  @override
  Future<Either<AppleSignInError, LoggedUserSession>> signInWithApple() async {
    try {
      final AppleAuthProvider provider = AppleAuthProvider()
        ..addScope(_kEmailAppleScope)
        ..addScope(_kNameAppleScope);

      final UserCredential userCredential = await _firebaseAuth.signInWithProvider(provider);

      final IdTokenResult? idTokenResult = await userCredential.user?.getIdTokenResult();

      if (idTokenResult == null) {
        await logout();
        throw StateError('No token result during sign in with Apple');
      }

      return Success<AppleSignInError, LoggedUserSession>(
        LoggedUserSession(
          email: userCredential.user!.email!,
          id: userCredential.user!.uid,
          token: idTokenResult.token!,
          tokenExpirationTime: idTokenResult.expirationTime,
          isEmailVerified: userCredential.user!.emailVerified,
          isNewUser: userCredential.additionalUserInfo!.isNewUser,
        ),
      );
    } on FirebaseAuthException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error signing in with Apple');

      return Failure<AppleSignInError, LoggedUserSession>(
        _mapFirebaseAuthExceptionToAppleSignInError(e),
      );
    }
  }

  @override
  Future<Either<HttpError, Account>> accountSync() async {
    try {
      final AccountDto accountDto = await _authenticationApiDataSource.accountSync();
      final Account account = accountDto.toDomain();
      return Success<HttpError, Account>(account);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error syncing accounts');
      return Failure<HttpError, Account>(e.handleException);
    }
  }

  @override
  String? getForgotPasswordEmail() => _forgotPasswordEmail;

  @override
  void setForgotPasswordEmail(String email) => _forgotPasswordEmail = email;

  @override
  Duration getRemainingTimeToResendEmail() => _resendEmailTimeDataSource.getRemainingTimeToResendEmail();

  @override
  @disposeMethod
  void dispose() => _sessionExpiredStreamController.close();

  EmailAndPasswordAuthenticationError _mapFirebaseAuthExceptionToEmailAndPasswordLoginError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'invalid-email' => const InvalidEmail(),
    'user-not-found' => const UserNotFound(),
    'wrong-password' => const WrongPassword(),
    'user-mismatch' => const UserMismatch(),
    'invalid-credential' => const InvalidCredentials(),
    'user-disabled' => const UserDisabled(),
    'too-many-requests' => const TooManyRequests(),
    'user-token-expired' => const UserTokenExpired(),
    'network-request-failed' => const NetworkRequestFailed(),
    'invalid-credential' || 'INVALID_LOGIN_CREDENTIALS' => const InvalidCredentials(),
    'operation-not-allowed' => const OperationNotAllowed(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };

  ChangePasswordError _mapFirebaseAuthExceptionToChangePasswordError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'requires-recent-login' => const RequiresRecentLogin(),
    'weak-password' => const WeakPassword(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };

  EmailAndPasswordAuthenticationError _mapFirebaseAuthExceptionToEmailAndPasswordRegisterError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'email-already-in-use' => const EmailTaken(),
    'too-many-requests' => const TooManyRequests(),
    'network-request-failed' => const NetworkRequestFailed(),
    'operation-not-allowed' => const OperationNotAllowed(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };

  reset_password_exception.ResetPasswordError _mapFirebaseAuthExceptionToResetPasswordError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'invalid-email' => const reset_password_exception.InvalidEmail(),
    'user-not-found' => const reset_password_exception.UserNotFound(),
    'too-many-requests' => const reset_password_exception.TooManyRequests(),
    'network-request-failed' => const reset_password_exception.NetworkRequestFailed(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };

  reauth_exception.ReauthenticateWithCredentialError _mapFirebaseAuthExceptionToReauthenticateWithCredentialError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'invalid-email' => const reauth_exception.InvalidEmail(),
    'user-not-found' => const reauth_exception.UserNotFound(),
    'wrong-password' => const reauth_exception.WrongPassword(),
    'user-mismatch' => const reauth_exception.UserMismatch(),
    'invalid-credential' => const reauth_exception.InvalidCredentials(),
    'too-many-requests' => const reauth_exception.TooManyRequests(),
    _ => reauth_exception.GenericAuthenticationError(
      message: firebaseAuthException.message ?? 'Reauthentication failed',
    ),
  };

  AppleSignInError _mapFirebaseAuthExceptionToAppleSignInError(FirebaseAuthException firebaseAuthException) =>
      switch (firebaseAuthException.code) {
        'user-disabled' => const AppleSignInUserDisabled(),
        'canceled' => const AppleSignInCanceled(),
        _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
      };

  provider_reauth_exception.ReauthenticateWithProviderError _mapFirebaseAuthExceptionToReauthWithProvider(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'user-mismatch' => const provider_reauth_exception.UserMismatch(),
    'user-not-found' => const provider_reauth_exception.UserNotFound(),
    'canceled' => const provider_reauth_exception.ReauthenticationCanceled(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };

  delete_acc_exception.DeleteAccountError _mapFirebaseAuthExceptionToDeleteAccountError(
    FirebaseAuthException firebaseAuthException,
  ) => switch (firebaseAuthException.code) {
    'requires-recent-login' => const delete_acc_exception.RequiresRecentLogin(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };
}
