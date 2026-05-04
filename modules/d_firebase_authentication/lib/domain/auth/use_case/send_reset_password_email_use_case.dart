import 'package:core/domain/general/service/general_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendResetPasswordEmailUseCase {
  final AuthService _authService;
  final ResendEmailTimeDataSource _resendEmailTimeDataSource;
  final GeneralService _generalService;

  const SendResetPasswordEmailUseCase(this._authService, this._resendEmailTimeDataSource, this._generalService);

  Future<Either<ResetPasswordError, void>> call(String email) async {
    final Either<ResetPasswordError, void> result = await _authService.sendResetPasswordEmail(email);
    return result.fold(
      Failure<ResetPasswordError, void>.new,
      (void success) {
        _resendEmailTimeDataSource.setEmailSentTimestamp(_generalService.currentTimestamp);
        return Success<ResetPasswordError, void>(success);
      },
    );
  }
}
