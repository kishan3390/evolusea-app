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

class FNotificationsStrings {
  FNotificationsStrings();

  static FNotificationsStrings? _current;

  static FNotificationsStrings get current {
    assert(
      _current != null,
      'No instance of FNotificationsStrings was loaded. Try to initialize the FNotificationsStrings delegate before accessing FNotificationsStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FNotificationsStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FNotificationsStrings();
      FNotificationsStrings._current = instance;

      return instance;
    });
  }

  static FNotificationsStrings of(BuildContext context) {
    final instance = FNotificationsStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FNotificationsStrings present in the widget tree. Did you add FNotificationsStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FNotificationsStrings? maybeOf(BuildContext context) {
    return Localizations.of<FNotificationsStrings>(
      context,
      FNotificationsStrings,
    );
  }

  /// `Notification Center`
  String get notifications_page_title {
    return Intl.message(
      'Notification Center',
      name: 'notifications_page_title',
      desc: '',
      args: [],
    );
  }

  /// `No notifications`
  String get notifications_page_empty_notifications {
    return Intl.message(
      'No notifications',
      name: 'notifications_page_empty_notifications',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FNotificationsStrings> {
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
  Future<FNotificationsStrings> load(Locale locale) =>
      FNotificationsStrings.load(locale);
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
