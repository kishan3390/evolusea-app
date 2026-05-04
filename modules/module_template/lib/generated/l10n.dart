// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class ModuleTemplateStrings {
  ModuleTemplateStrings();

  static ModuleTemplateStrings? _current;

  static ModuleTemplateStrings get current {
    assert(
      _current != null,
      'No instance of ModuleTemplateStrings was loaded. Try to initialize the ModuleTemplateStrings delegate before accessing ModuleTemplateStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<ModuleTemplateStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = ModuleTemplateStrings();
      ModuleTemplateStrings._current = instance;

      return instance;
    });
  }

  static ModuleTemplateStrings of(BuildContext context) {
    final instance = ModuleTemplateStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of ModuleTemplateStrings present in the widget tree. Did you add ModuleTemplateStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static ModuleTemplateStrings? maybeOf(BuildContext context) {
    return Localizations.of<ModuleTemplateStrings>(
      context,
      ModuleTemplateStrings,
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<ModuleTemplateStrings> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'th'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<ModuleTemplateStrings> load(Locale locale) =>
      ModuleTemplateStrings.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
