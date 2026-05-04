import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/apple_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignInWithAppleUseCase {
  final AuthService _authService;
  final TokenStorageService _tokenStorageService;
  final PaymentService _paymentService;
  final PushNotificationsService _pushNotificationsService;

  const SignInWithAppleUseCase(
    this._authService,
    this._tokenStorageService,
    this._paymentService,
    this._pushNotificationsService,
  );

  Future<Either<AppleSignInError, LoggedUser>> call() async {
    final Either<AppleSignInError, LoggedUserSession> userSession = await _authService.signInWithApple();

    return userSession.fold(
      Failure<AppleSignInError, LoggedUser>.new,
      (LoggedUserSession userSession) async {
        final List<Either<GenericError, void>> partialResults = <Either<GenericError, void>>[
          await _tokenStorageService.saveToken(
            userSession.token,
            userSession.tokenExpirationTime,
          ),
          await _chainAccountSyncWithPayment(),
        ];

        await _pushNotificationsService.registerNewToken();

        if (partialResults.any((Either<GenericError, void> result) => result.isFailure())) {
          const GenericAppleSignInAuthenticationError error = GenericAppleSignInAuthenticationError(
            message: 'Login failed',
          );
          return const Failure<GenericAppleSignInAuthenticationError, LoggedUser>(error);
        }
        return Success<AppleSignInError, LoggedUser>(
          AppleLoggedUser(
            id: userSession.id,
            email: userSession.email,
            isNewUser: userSession.isNewUser,
            emailVerified: userSession.isEmailVerified,
          ),
        );
      },
    );
  }

  Future<Either<GenericError, void>> _chainAccountSyncWithPayment() async {
    final Either<HttpError, Account> accountResult = await _authService.accountSync();
    return accountResult.fold(
      (HttpError error) => Failure<GenericError, void>(error),
      (Account account) async => _paymentService.setUserIdentifier(account.id),
    );
  }
}
