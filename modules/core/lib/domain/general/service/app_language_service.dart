import 'dart:ui';

abstract class AppLanguageService {
  Future<void> setLanguage(Locale language);
  Future<Locale?> getLanguage();
}
