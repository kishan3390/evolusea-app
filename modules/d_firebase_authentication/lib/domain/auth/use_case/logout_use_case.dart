import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUseCase {
  final AuthService _authService;
  final TokenStorageService _tokenStorageService;
  final UserService _userService;
  final PushNotificationsService _pushNotificationsService;
  final PaymentService _paymentService;
  final GenericErrorHandler _genericErrorHandler;

  const LogoutUseCase(
    this._authService,
    this._tokenStorageService,
    this._userService,
    this._pushNotificationsService,
    this._paymentService,
    this._genericErrorHandler,
  );

  Future<Either<GenericError, void>> call() async {
    final List<Either<GenericError, void>> partialResults = <Either<GenericError, void>>[
      await _cleanupPushNotifications(),
      await _paymentService.clearUserIdentifier(),
      await _authService.logout(),
      await _deleteToken(),
    ];
    _userService.onLoggedOut();

    final Iterable<String> errorMessages = partialResults
        .where((Either<GenericError, void> result) => result.isFailure())
        .map(
          (Either<GenericError, void> result) => result.fold(
            (GenericError error) => error.toString(),
            (_) => null,
          ),
        )
        .whereType<String>();

    if (errorMessages.isNotEmpty) {
      final PlatformError error = PlatformError(message: 'Logout failed: ${errorMessages.join(', ')}');
      _genericErrorHandler.log(error.message!);
      return Failure<GenericError, void>(error);
    }

    return const Success<GenericError, void>(null);
  }

  Future<Either<GenericError, void>> _cleanupPushNotifications() async {
    try {
      final String? token = await _tokenStorageService.getTokenOrNull();
      if (token != null) {
        return await _pushNotificationsService.unregisterToken().timeout(const Duration(seconds: 15));
      }
      return const Success<GenericError, void>(null);
    } catch (e) {
      return Failure<GenericError, void>(
        PlatformError(message: 'Failed to cleanup push notifications: $e'),
      );
    }
  }

  Future<Either<GenericError, void>> _deleteToken() async {
    try {
      await _tokenStorageService.deleteToken();
      return const Success<GenericError, void>(null);
    } catch (e) {
      return Failure<GenericError, void>(
        PlatformError(message: 'Failed to delete token: $e'),
      );
    }
  }
}
