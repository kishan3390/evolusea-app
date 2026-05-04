import 'package:core/utils/staging_environment.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FlutterSecureStorageModule {
  @lazySingleton
  @dev
  @prod
  @staging
  FlutterSecureStorage get flutterSecureStorage => const FlutterSecureStorage();
}
