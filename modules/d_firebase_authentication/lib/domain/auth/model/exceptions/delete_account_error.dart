import 'package:core/utils/error_handling/generic_error.dart';

sealed class DeleteAccountError implements GenericError {
  const DeleteAccountError();
}

class RequiresRecentLogin extends DeleteAccountError {
  const RequiresRecentLogin();
}
