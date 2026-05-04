import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_cubit.dart';
import 'package:flutter/cupertino.dart';

class ConfirmPasswordGenericFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const ConfirmPasswordGenericFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters =>
      Map<Type, ErrorMessageGetter>.fromEntries(<MapEntry<Type, ErrorMessageGetter>>[
        ...super.messageGetters.entries,
        MapEntry<Type, ErrorMessageGetter>(CredentialsAreInvalid, getCredentialsAreInvalidMessage),
      ]);

  String getCredentialsAreInvalidMessage() =>
      FAuthenticationStrings.current.delete_account_page_password_input_validation_password_invalid;
}
