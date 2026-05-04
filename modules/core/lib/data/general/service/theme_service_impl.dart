import 'package:collection/collection.dart';
import 'package:core/domain/general/service/theme_service.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _kThemeKey = 'theme';

@Injectable(as: ThemeService)
class ThemeServiceImpl implements ThemeService {
  final SharedPreferencesAsync _sharedPreferences;

  const ThemeServiceImpl(this._sharedPreferences);

  @override
  Future<ThemeMode?> getThemeMode() async {
    final String? themeMode = await _sharedPreferences.getString(_kThemeKey);
    return ThemeMode.values.firstWhereOrNull((ThemeMode element) => element.name == themeMode);
  }

  @override
  Future<void> saveThemeMode(ThemeMode themeMode) => _sharedPreferences.setString(_kThemeKey, themeMode.name);
}
