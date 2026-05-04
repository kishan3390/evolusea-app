import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/register_by_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_verification_email_use_case.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_presentation_event.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterCubit extends DorCubit<RegisterState>
    with BlocPresentationMixin<RegisterState, RegisterPresentationEvent> {
  final RegisterByEmailUseCase _registerByEmailUseCase;
  final SendVerificationEmailUseCase _sendVerificationEmailUseCase;
  final AnalyticsService _analyticsService;

  RegisterCubit(this._registerByEmailUseCase, this._sendVerificationEmailUseCase, this._analyticsService)
    : super(const RegisterStateInitial());

  Future<void> registerByEmail(EmailPasswordCredentials credentials) async {
    emit(const RegisterStateLoading());
    final Either<EmailAndPasswordAuthenticationError, void> result = await _registerByEmailUseCase(credentials);
    await result.fold(
      (EmailAndPasswordAuthenticationError error) {
        emit(const RegisterStateInitial());
        emitPresentation(RegisterFailure(error));
      },
      (_) async {
        await _sendVerificationEmailUseCase();
        unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.signupEmailSubmitted));
        emitPresentation(RegisterSuccess(credentials.email));
      },
    );
  }

  Future<void> logPrivacyPolicyToAnalytics() async {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.privacyPolicyViewed));
  }

  Future<void> logTermsAndConditionsToAnalytics() async {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.termsAndConditionsViewed));
  }
}
