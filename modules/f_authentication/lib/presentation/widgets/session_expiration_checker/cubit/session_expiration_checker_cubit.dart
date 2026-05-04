import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_state.dart';
import 'package:injectable/injectable.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:core/utils/error_handling/either.dart';

@injectable
class SessionExpirationCheckerCubit extends DorCubit<SessionExpirationCheckerState> {
  final LogoutUseCase _logoutUseCase;
  final AuthService _authService;
  final PaymentService _paymentService;
  final UserService _userService;

  StreamSubscription<SessionExpiredEvent>? _sessionExpiredSubscription;

  SessionExpirationCheckerCubit(this._logoutUseCase, this._authService, this._paymentService, this._userService)
    : super(const SessionExpirationCheckerIdleState());

  Future<void> init() async {
    await _listenToSessionExpiredStream();
    final LoggedUser? currentUser = _authService.currentUser;
    if (currentUser == null) {
      await logout();
    } else {
      final Either<HttpError, Profile> profileResult = await _userService.getProfile();
      await profileResult.fold(
        (HttpError error) {},
        (Profile profile) async {
          await _paymentService.setUserIdentifier(profile.accountId);
        },
      );
      emit(const SessionExpirationCheckerAuthenticatedState());
    }
  }

  Future<void> _listenToSessionExpiredStream() async {
    await _sessionExpiredSubscription?.cancel();
    _sessionExpiredSubscription = _authService.sessionExpiredStream.listen((SessionExpiredEvent event) async {
      if (event == SessionExpiredEvent.sessionExpired) {
        await logout();
      }
    });
  }

  Future<void> logout() async {
    await _logoutUseCase();
    emit(const SessionExpirationCheckerUnauthenticatedState());
  }

  @override
  Future<void> close() async {
    await _sessionExpiredSubscription?.cancel();
    return super.close();
  }
}
