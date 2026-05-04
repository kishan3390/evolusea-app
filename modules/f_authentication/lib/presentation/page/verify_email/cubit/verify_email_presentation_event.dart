import 'package:equatable/equatable.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_cubit.dart';

sealed class VerifyEmailPresentationEvent extends Equatable {
  const VerifyEmailPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class VerifyEmailGoToSuccessPage extends VerifyEmailPresentationEvent {
  const VerifyEmailGoToSuccessPage();
}

class VerifyEmailEmailWasSentSnackBar extends VerifyEmailPresentationEvent {
  const VerifyEmailEmailWasSentSnackBar();
}

class VerifyEmailShowErrorSnackBar extends VerifyEmailPresentationEvent {
  final VerifyEmailErrorType type;

  const VerifyEmailShowErrorSnackBar(this.type);

  @override
  List<Object> get props => <Object>[type];
}

class VerifyEmailLoggedOut extends VerifyEmailPresentationEvent {
  const VerifyEmailLoggedOut();
}
