import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/change_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_credentials_exception.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_presentation_event.dart'
    as change_password_presentation_event;
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordCubit extends DorCubit<ChangePasswordState>
    with
        BlocPresentationMixin<ChangePasswordState, change_password_presentation_event.ChangePasswordPresentationEvent> {
  final AuthService _authService;

  ChangePasswordCubit(this._authService) : super(const ChangePasswordStateInitial());

  Future<void> changePassword(String currentPassword, String newPassword) async {
    emit(const ChangePasswordStateLoading());
    final Either<ReauthenticateWithCredentialError, void> reauthenticateResult = await _authService.reauthenticate(
      currentPassword,
    );
    await reauthenticateResult.fold(
      (ReauthenticateWithCredentialError error) {
        emitPresentation(
          switch (error) {
            WrongPassword() ||
            InvalidCredentials() => const change_password_presentation_event.ChangePasswordWrongPassword(),
            _ => const change_password_presentation_event.ChangePasswordError(),
          },
        );
      },
      (_) async {
        final Either<ChangePasswordError, void> changePasswordResult = await _authService.changePassword(
          newPassword: newPassword,
        );

        changePasswordResult.fold(
              (ChangePasswordError error) => emitPresentation(const change_password_presentation_event.ChangePasswordError()),
              (_) => emitPresentation(const change_password_presentation_event.ChangePasswordSuccess()),
        );
      },
    );

    emit(const ChangePasswordStateInitial());
  }
}
