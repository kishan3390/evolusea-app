import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterByEmailUseCase {
  final AuthService _authService;
  final TokenStorageService _tokenStorageService;

  const RegisterByEmailUseCase(
    this._authService,
    this._tokenStorageService,
  );

  Future<Either<EmailAndPasswordAuthenticationError, LoggedUser>> call(EmailPasswordCredentials credentials) async {
    final Either<EmailAndPasswordAuthenticationError, LoggedUserSession> loggedUserCredentials = await _authService
        .registerByEmail(credentials);

    return loggedUserCredentials.fold(
      Failure<EmailAndPasswordAuthenticationError, LoggedUser>.new,
      (LoggedUserSession loggedUserCredentials) async {
        await _tokenStorageService.saveToken(loggedUserCredentials.token, loggedUserCredentials.tokenExpirationTime);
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
