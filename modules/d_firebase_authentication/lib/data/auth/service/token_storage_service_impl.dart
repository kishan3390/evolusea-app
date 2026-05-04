import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

const String _accessTokenKey = 'access_token';
const String _accessTokenExpirationTimeKey = 'access_token_expiration_time';

@Singleton(as: TokenStorageService)
class TokenStorageServiceImpl implements TokenStorageService {
  final FlutterSecureStorage _secureStorage;

  const TokenStorageServiceImpl(this._secureStorage);

  @override
  Future<Either<PlatformError, void>> saveToken(String token, DateTime? expirationTime) async {
    try {
      await Future.wait(<Future<void>>[
        _secureStorage.write(key: _accessTokenKey, value: token),
        _secureStorage.write(key: _accessTokenExpirationTimeKey, value: expirationTime?.toIso8601String()),
      ]);
      return const Success<PlatformError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PlatformError, void>(PlatformError(message: e.message ?? 'Error saving token'));
    }
  }

  @override
  Future<void> deleteToken() => Future.wait(<Future<void>>[
    _secureStorage.delete(key: _accessTokenKey),
    _secureStorage.delete(key: _accessTokenExpirationTimeKey),
  ]);

  @override
  Future<DateTime?> getTokenExpirationTimeOrNull() async {
    final String? dateString = await _secureStorage.read(key: _accessTokenExpirationTimeKey);

    if (dateString == null) {
      return null;
    }
    return DateTime.parse(dateString);
  }

  @override
  Future<String?> getTokenOrNull() => _secureStorage.read(key: _accessTokenKey);
}
