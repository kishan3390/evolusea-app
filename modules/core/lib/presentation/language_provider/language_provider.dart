import 'dart:ui';

import 'package:core/domain/enums/app_languages.dart';
import 'package:core/domain/general/service/app_language_service.dart';
import 'package:core/utils/initializable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

final Locale _defaultLocale = AppLanguage.english.locale;
final List<Locale> _supportedLocales = AppLanguage.values.map((AppLanguage language) => language.locale).toList();

@singleton
class LanguageProvider with ChangeNotifier, AsyncInitializableMixin {
  final AppLanguageService _languageService;

  LanguageProvider(this._languageService);

  Locale selectedLocale = _defaultLocale;

  Locale get language => selectedLocale;

  List<Locale> get supportedLocales => _supportedLocales;

  @override
  Future<void> init() async {
    if (alreadyInitialized) {
      return;
    }

    // Check if there's a saved language preference
    final Locale? savedLocale = await _languageService.getLanguage();

    if (savedLocale != null) {
      selectedLocale = savedLocale;
    } else {
      // If no saved preference, check if device language is supported
      final Locale deviceLocale = PlatformDispatcher.instance.locale;
      final bool isDeviceLanguageSupported = _supportedLocales.any(
        (Locale locale) => locale.languageCode == deviceLocale.languageCode,
      );

      if (isDeviceLanguageSupported) {
        selectedLocale = deviceLocale;
      } else {
        selectedLocale = _defaultLocale;
      }
    }

    return super.init();
  }

  Future<void> setLocale(Locale locale) async {
    selectedLocale = locale;
    await _languageService.setLanguage(locale);
    notifyListeners();
  }
}
