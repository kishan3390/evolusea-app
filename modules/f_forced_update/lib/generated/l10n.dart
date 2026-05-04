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

class FForcedUpdateStrings {
  FForcedUpdateStrings();

  static FForcedUpdateStrings? _current;

  static FForcedUpdateStrings get current {
    assert(
      _current != null,
      'No instance of FForcedUpdateStrings was loaded. Try to initialize the FForcedUpdateStrings delegate before accessing FForcedUpdateStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FForcedUpdateStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FForcedUpdateStrings();
      FForcedUpdateStrings._current = instance;

      return instance;
    });
  }

  static FForcedUpdateStrings of(BuildContext context) {
    final instance = FForcedUpdateStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FForcedUpdateStrings present in the widget tree. Did you add FForcedUpdateStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FForcedUpdateStrings? maybeOf(BuildContext context) {
    return Localizations.of<FForcedUpdateStrings>(
      context,
      FForcedUpdateStrings,
    );
  }

  /// `Update required`
  String get force_update_page_title {
    return Intl.message(
      'Update required',
      name: 'force_update_page_title',
      desc: '',
      args: [],
    );
  }

  /// `This update keeps your data safe and the app running smoothly.`
  String get force_update_page_description {
    return Intl.message(
      'This update keeps your data safe and the app running smoothly.',
      name: 'force_update_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Update now`
  String get force_update_page_button {
    return Intl.message(
      'Update now',
      name: 'force_update_page_button',
      desc: '',
      args: [],
    );
  }

  /// `Maintenance in Progress`
  String get maintenance_mode_page_title {
    return Intl.message(
      'Maintenance in Progress',
      name: 'maintenance_mode_page_title',
      desc: '',
      args: [],
    );
  }

  /// `We’re working on improving the app to give you the best experience. We’ll be back shortly!`
  String get maintenance_mode_page_description {
    return Intl.message(
      'We’re working on improving the app to give you the best experience. We’ll be back shortly!',
      name: 'maintenance_mode_page_description',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FForcedUpdateStrings> {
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
  Future<FForcedUpdateStrings> load(Locale locale) =>
      FForcedUpdateStrings.load(locale);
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
