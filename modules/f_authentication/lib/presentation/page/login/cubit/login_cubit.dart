import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/login_by_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_presentation_event.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends DorCubit<LoginState> with BlocPresentationMixin<LoginState, LoginPresentationEvent> {
  final LoginByEmailUseCase _loginByEmailUseCase;
  final LogoutUseCase _logoutUseCase;
  final AnalyticsService _analyticsService;

  LoginCubit(this._loginByEmailUseCase, this._analyticsService, this._logoutUseCase) : super(const LoginStateInitial());

  Future<void> loginByEmail(EmailPasswordCredentials credentials) async {
    emit(const LoginStateLoading());
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.loginEmailSubmitted));
    final Either<EmailAndPasswordAuthenticationError, void> result = await _loginByEmailUseCase(credentials);
    await result.fold(
      (EmailAndPasswordAuthenticationError error) async {
        unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.loginEmailFailed));
        await _logoutUseCase();
        emitPresentation(LoginFailure(error));
        emit(const LoginStateInitial());
      },
      (_) {
        unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.loginEmailSucceeded));
        emitPresentation(const LoginSuccess());
      },
    );
  }
}
