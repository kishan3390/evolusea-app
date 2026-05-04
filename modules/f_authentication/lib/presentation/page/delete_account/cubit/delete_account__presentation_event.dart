import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart';
import 'package:equatable/equatable.dart';

sealed class DeleteAccountPresentationEvent extends Equatable {
  const DeleteAccountPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class DeleteAccountDeleted extends DeleteAccountPresentationEvent {
  const DeleteAccountDeleted();
}

class DeleteAccountFailure extends DeleteAccountPresentationEvent {
  const DeleteAccountFailure();
}

class DeleteAccountReauthFailure extends DeleteAccountPresentationEvent {
  final ReauthenticateWithProviderError exception;

  const DeleteAccountReauthFailure(this.exception);

  @override
  List<Object> get props => <Object>[exception];
}
