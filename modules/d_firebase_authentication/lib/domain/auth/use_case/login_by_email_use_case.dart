import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginByEmailUseCase {
  final AuthService _authService;
  final TokenStorageService _tokenStorageService;
  final PushNotificationsService _pushNotificationsService;
  final PaymentService _paymentService;

  const LoginByEmailUseCase(
    this._authService,
    this._tokenStorageService,
    this._pushNotificationsService,
    this._paymentService,
  );

  Future<Either<GenericError, void>> _chainAccountSyncWithPayment() async {
    final Either<HttpError, Account> accountResult = await _authService.accountSync();
    return accountResult.fold(
      (HttpError error) => Failure<GenericError, void>(error),
      (Account account) async => _paymentService.setUserIdentifier(account.id),
    );
  }

  Future<Either<EmailAndPasswordAuthenticationError, LoggedUser>> call(
    EmailPasswordCredentials loginCredentials,
  ) async {
    final Either<EmailAndPasswordAuthenticationError, LoggedUserSession> loggedUserCredentials = await _authService
        .logInByEmail(loginCredentials);
    return loggedUserCredentials.fold(
      Failure<EmailAndPasswordAuthenticationError, LoggedUser>.new,
      (LoggedUserSession loggedUserCredentials) async {
        final List<Either<GenericError, void>> partialResults = <Either<GenericError, void>>[
          await _tokenStorageService.saveToken(
            loggedUserCredentials.token,
            loggedUserCredentials.tokenExpirationTime,
          ),
          await _chainAccountSyncWithPayment(),
        ];

        await _pushNotificationsService.registerNewToken();

        if (partialResults.any((Either<GenericError, void> result) => result.isFailure())) {
          const GenericAuthenticationError error = GenericAuthenticationError(message: 'Login failed');
          return const Failure<EmailAndPasswordAuthenticationError, LoggedUser>(error);
        }

        return Success<EmailAndPasswordAuthenticationError, LoggedUser>(
          EmailLoggedUser(
            email: loggedUserCredentials.email,
            id: loggedUserCredentials.id,
            isNewUser: loggedUserCredentials.isNewUser,
            emailVerified: loggedUserCredentials.isEmailVerified,
          ),
        );
      },
    );
  }
}
