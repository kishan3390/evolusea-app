import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/google_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_google_use_case.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class GoogleSignInCubit extends DorCubit<GoogleSignInState> {
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  final AnalyticsService _analyticsService;
  final LogoutUseCase _logoutUseCase;

  GoogleSignInCubit(this._signInWithGoogleUseCase, this._analyticsService, this._logoutUseCase)
    : super(const GoogleSignInInitial());

  Future<void> signIn() async {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.socialSignInStarted,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.type: 'Google',
        },
      ),
    );
    final Either<GoogleSignInResult, LoggedUser> result = await _signInWithGoogleUseCase();

    await result.fold(
      (GoogleSignInResult error) async {
        if (error is GoogleSignInCanceled) {
          return;
        }
        await _logoutUseCase();
        emit(const GoogleSignInFailure());
        emit(const GoogleSignInInitial());
      },
      (LoggedUser loggedUser) {
        if (loggedUser.isNewUser) {
          emit(const GoogleSignInNewUser());
        } else {
          emit(const GoogleSignInSuccess());
        }
      },
    );
  }
}
