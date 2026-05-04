import 'package:core/utils/staging_environment.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class SharedPreferencesModule {
  @lazySingleton
  @dev
  @prod
  @staging
  SharedPreferencesAsync get sharedPreferences => SharedPreferencesAsync();
}
