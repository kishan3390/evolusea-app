import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/apple_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_apple_use_case.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AppleSignInCubit extends DorCubit<AppleSignInState> {
  final SignInWithAppleUseCase _signInWithAppleUseCase;
  final AnalyticsService _analyticsService;
  final LogoutUseCase _logoutUseCase;

  AppleSignInCubit(this._signInWithAppleUseCase, this._analyticsService, this._logoutUseCase)
    : super(const AppleSignInInitial());

  Future<void> signIn() async {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.authLoginAppleTapped,
      ),
    );
    final Either<AppleSignInError, LoggedUser> result = await _signInWithAppleUseCase();
    await result.fold(
      (AppleSignInError error) async {
        if (error is AppleSignInCanceled) {
          return;
        }
        await _logoutUseCase();
        emit(const AppleSignInFailure());
        emit(const AppleSignInInitial());
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.authLoginAppleFailed,
          ),
        );
      },
      (LoggedUser loggedUser) {
        if (loggedUser.isNewUser) {
          emit(const AppleSignInNewUser());
        } else {
          emit(const AppleSignInSuccess());
        }
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.authLoginAppleSucceeded,
          ),
        );
      },
    );
  }
}
