import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteUserUseCase {
  final AuthService _authService;
  final UserService _userService;
  final TokenStorageService _tokenStorageService;

  const DeleteUserUseCase(
    this._authService,
    this._userService,
    this._tokenStorageService,
  );

  Future<Either<GenericError, void>> call() async {
    final Either<GenericError, void> deleteAccountResult = await _authService.deleteAccount();
    _userService.onDeletedAccount();
    await _tokenStorageService.deleteToken();
    return deleteAccountResult;
  }
}
