import 'package:core/utils/error_handling.dart';

abstract class TokenStorageService {
  Future<Either<PlatformError, void>> saveToken(String token, DateTime? expirationTime);

  Future<void> deleteToken();

  Future<String?> getTokenOrNull();

  Future<DateTime?> getTokenExpirationTimeOrNull();
}
