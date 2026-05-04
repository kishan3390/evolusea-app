import 'dart:ui';

import 'package:core/domain/general/service/app_language_service.dart';
import 'package:devicelocale/devicelocale.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _kLanguageKey = 'current_language';

@Singleton(as: AppLanguageService)
class AppLanguageServiceImpl implements AppLanguageService {
  final SharedPreferencesAsync _sharedPreferences;

  const AppLanguageServiceImpl(this._sharedPreferences);

  @override
  Future<void> setLanguage(Locale language) async {
    await _sharedPreferences.setString(_kLanguageKey, language.languageCode);

    if (await Devicelocale.isLanguagePerAppSettingSupported) {
      await Devicelocale.setLanguagePerApp(language);
    }
  }

  @override
  Future<Locale?> getLanguage() async {
    final String? language = await _sharedPreferences.getString(_kLanguageKey);
    if (language == null) return null;
    return Locale.fromSubtags(languageCode: language);
  }
}
