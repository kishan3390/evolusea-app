import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_credentials_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart'
    as provider_reauth;
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/delete_user_use_case.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account__presentation_event.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_state.dart';
import 'package:injectable/injectable.dart';

class CredentialsAreInvalid implements ValidationError {
  const CredentialsAreInvalid();
}

@injectable
class DeleteAccountCubit extends DorCubit<DeleteAccountState>
    with BlocPresentationMixin<DeleteAccountState, DeleteAccountPresentationEvent> {
  final AuthService _authService;
  final DeleteUserUseCase _deleteUserUseCase;

  DeleteAccountCubit(this._authService, this._deleteUserUseCase) : super(const DeleteAccountStateInitial());

  void init() {
    final LoggedUser user = _authService.currentUser!;
    emit(
      DeleteAccountStateLoaded(
        passwordField: const RequiredGenericField<String>.pure(),
        email: switch (user) {
          EmailLoggedUser(email: final String email) ||
          GoogleLoggedUser(email: final String email) ||
          AppleLoggedUser(email: final String email) => email,
        },
        status: DeleteAccountStatus.idle,
        user: user,
      ),
    );
  }

  void changePassword(String newPassword) {
    final RequiredGenericField<String> passwordField = RequiredGenericField<String>.dirty(value: newPassword);
    final DeleteAccountStateLoaded state = this.state as DeleteAccountStateLoaded;

    emit(state.copyWith(passwordField: passwordField));
  }

  Future<void> deleteAccount() => switch ((state as DeleteAccountStateLoaded).user) {
    EmailLoggedUser() => _deleteEmailAccount(),
    GoogleLoggedUser() || AppleLoggedUser() => _deleteProviderAccount(),
  };

  Future<void> _deleteEmailAccount() async {
    final DeleteAccountStateLoaded state = this.state as DeleteAccountStateLoaded;

    emit(state.copyWith(status: DeleteAccountStatus.loading));
    final Either<ReauthenticateWithCredentialError, void> reauthenticateResult = await _authService.reauthenticate(
      state.passwordField.value!,
    );

    await reauthenticateResult.fold(
      (ReauthenticateWithCredentialError error) {
        final ValidationError? validationError = switch (error) {
          WrongPassword() || InvalidCredentials() => const CredentialsAreInvalid(),
          _ => null,
        };
        emit(
          state.copyWith(
            passwordField: validationError != null
                ? RequiredGenericField<String>.withError(
                    error: const CredentialsAreInvalid(),
                    value: state.passwordField.value,
                  )
                : null,
            status: DeleteAccountStatus.idle,
          ),
        );
        if (validationError == null) {
          emitPresentation(const DeleteAccountFailure());
        }
      },
      (_) async {
        final Either<GenericError, void> deleteUserResult = await _deleteUserUseCase();
        deleteUserResult.fold(
          (GenericError error) {
            emit(state.copyWith(status: DeleteAccountStatus.idle));
            emitPresentation(const DeleteAccountFailure());
          },
          (void _) {
            emit(state.copyWith(status: DeleteAccountStatus.idle));
            emitPresentation(const DeleteAccountDeleted());
          },
        );
      },
    );
  }

  Future<void> _deleteProviderAccount() async {
    final DeleteAccountStateLoaded state = this.state as DeleteAccountStateLoaded;
    emit(state.copyWith(status: DeleteAccountStatus.loading));
    final Either<GenericError, void> deleteUserResult = await _deleteUserUseCase();
    deleteUserResult.fold(
      (GenericError error) => unawaited(_reauthenticateWithProviderAndDelete()),
      (_) {
        emit(state.copyWith(status: DeleteAccountStatus.idle));
        emitPresentation(const DeleteAccountDeleted());
      },
    );
  }

  Future<void> _reauthenticateWithProviderAndDelete() async {
    final DeleteAccountStateLoaded state = this.state as DeleteAccountStateLoaded;
    emit(state.copyWith(status: DeleteAccountStatus.loading));
    final Either<provider_reauth.ReauthenticateWithProviderError, void> reauthenticateResult = await _authService
        .reauthenticateWithProvider();
    await reauthenticateResult.fold(
      (provider_reauth.ReauthenticateWithProviderError error) {
        emit(state.copyWith(status: DeleteAccountStatus.idle));
        switch (error) {
          case provider_reauth.ReauthenticationCanceled():
            doNothing();
          case provider_reauth.ReauthenticationFailure():
          case provider_reauth.UserMismatch():
          case provider_reauth.UserNotFound():
            emitPresentation(DeleteAccountReauthFailure(error));
        }
      },
      (_) async {
        await _deleteProviderAccount();
        emit(state.copyWith(status: DeleteAccountStatus.idle));
      },
    );
  }
}
