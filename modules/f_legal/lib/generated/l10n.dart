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

class FLegalStrings {
  FLegalStrings();

  static FLegalStrings? _current;

  static FLegalStrings get current {
    assert(
      _current != null,
      'No instance of FLegalStrings was loaded. Try to initialize the FLegalStrings delegate before accessing FLegalStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FLegalStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FLegalStrings();
      FLegalStrings._current = instance;

      return instance;
    });
  }

  static FLegalStrings of(BuildContext context) {
    final instance = FLegalStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FLegalStrings present in the widget tree. Did you add FLegalStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FLegalStrings? maybeOf(BuildContext context) {
    return Localizations.of<FLegalStrings>(context, FLegalStrings);
  }

  /// `Evolusea`
  String get licenses_page_app_name {
    return Intl.message(
      'Evolusea',
      name: 'licenses_page_app_name',
      desc: '',
      args: [],
    );
  }

  /// `Contact`
  String get contact_title {
    return Intl.message('Contact', name: 'contact_title', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacy_policy_title {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy_title',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get terms_and_conditions_title {
    return Intl.message(
      'Terms & Conditions',
      name: 'terms_and_conditions_title',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FLegalStrings> {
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
  Future<FLegalStrings> load(Locale locale) => FLegalStrings.load(locale);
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
