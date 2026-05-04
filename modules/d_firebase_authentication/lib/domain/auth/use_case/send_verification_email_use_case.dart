import 'package:core/domain/general/service/general_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendVerificationEmailUseCase {
  final AuthService _authService;
  final ResendEmailTimeDataSource _resendEmailTimeDataSource;
  final GeneralService _generalService;

  const SendVerificationEmailUseCase(this._authService, this._resendEmailTimeDataSource, this._generalService);

  Future<Either<FirebaseError, void>> call() async {
    final Either<FirebaseError, void> result = await _authService.sendVerificationEmail();
    return result.fold(
      Failure<FirebaseError, void>.new,
      (void success) {
        _resendEmailTimeDataSource.setEmailSentTimestamp(_generalService.currentTimestamp);
        return Success<FirebaseError, void>(success);
      },
    );
  }
}
