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

class FWisdomStoriesStrings {
  FWisdomStoriesStrings();

  static FWisdomStoriesStrings? _current;

  static FWisdomStoriesStrings get current {
    assert(
      _current != null,
      'No instance of FWisdomStoriesStrings was loaded. Try to initialize the FWisdomStoriesStrings delegate before accessing FWisdomStoriesStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FWisdomStoriesStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FWisdomStoriesStrings();
      FWisdomStoriesStrings._current = instance;

      return instance;
    });
  }

  static FWisdomStoriesStrings of(BuildContext context) {
    final instance = FWisdomStoriesStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FWisdomStoriesStrings present in the widget tree. Did you add FWisdomStoriesStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FWisdomStoriesStrings? maybeOf(BuildContext context) {
    return Localizations.of<FWisdomStoriesStrings>(
      context,
      FWisdomStoriesStrings,
    );
  }

  /// `Wisdom Stories`
  String get wisdom_stories_page_title {
    return Intl.message(
      'Wisdom Stories',
      name: 'wisdom_stories_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Inspiring words that open new paths`
  String get wisdom_stories_page_list_title {
    return Intl.message(
      'Inspiring words that open new paths',
      name: 'wisdom_stories_page_list_title',
      desc: '',
      args: [],
    );
  }

  /// `No Wisdom Stories available`
  String get wisdom_stories_page_empty_list_title {
    return Intl.message(
      'No Wisdom Stories available',
      name: 'wisdom_stories_page_empty_list_title',
      desc: '',
      args: [],
    );
  }

  /// `There are currently no Wisdom Stories to display. Please check back later.`
  String get wisdom_stories_page_empty_list_description {
    return Intl.message(
      'There are currently no Wisdom Stories to display. Please check back later.',
      name: 'wisdom_stories_page_empty_list_description',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FWisdomStoriesStrings> {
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
  Future<FWisdomStoriesStrings> load(Locale locale) =>
      FWisdomStoriesStrings.load(locale);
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
