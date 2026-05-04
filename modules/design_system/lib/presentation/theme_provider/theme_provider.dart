import 'package:core/domain/general/service/theme_service.dart';
import 'package:core/utils/initializable.dart';
import 'package:design_system/style/themes.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ThemeProvider with ChangeNotifier, AsyncInitializableMixin {
  final ThemeService _themeService;

  ThemeProvider(this._themeService);

  late ThemeMode _themeMode = ThemeMode.system;
  late Iterable<ThemeExtension<dynamic>> _theme = lightTheme;

  ThemeMode get themeMode => _themeMode;

  Iterable<ThemeExtension<dynamic>> get theme => _theme;

  @override
  Future<void> init() async {
    if (alreadyInitialized) {
      return;
    }
    final ThemeMode? savedTheme = await _themeService.getThemeMode();

    if (savedTheme != null) {
      savedTheme == ThemeMode.dark ? await setDarkTheme(saveTheme: false) : await setLightTheme(saveTheme: false);
    } else {
      final Brightness brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
      brightness == Brightness.dark ? await setDarkTheme(saveTheme: false) : await setLightTheme(saveTheme: false);
    }
    return super.init();
  }

  Future<void> setDarkTheme({bool saveTheme = true}) async {
    _theme = darkTheme;
    _themeMode = ThemeMode.dark;
    if (saveTheme) {
      await _themeService.saveThemeMode(_themeMode);
    }
    notifyListeners();
  }

  Future<void> setLightTheme({bool saveTheme = true}) async {
    _theme = lightTheme;
    _themeMode = ThemeMode.light;
    if (saveTheme) {
      await _themeService.saveThemeMode(_themeMode);
    }
    notifyListeners();
  }
}
