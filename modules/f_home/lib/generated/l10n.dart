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

class FHomeStrings {
  FHomeStrings();

  static FHomeStrings? _current;

  static FHomeStrings get current {
    assert(
      _current != null,
      'No instance of FHomeStrings was loaded. Try to initialize the FHomeStrings delegate before accessing FHomeStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FHomeStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FHomeStrings();
      FHomeStrings._current = instance;

      return instance;
    });
  }

  static FHomeStrings of(BuildContext context) {
    final instance = FHomeStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FHomeStrings present in the widget tree. Did you add FHomeStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FHomeStrings? maybeOf(BuildContext context) {
    return Localizations.of<FHomeStrings>(context, FHomeStrings);
  }

  /// `View all`
  String get home_appbar_view_all_quotes_button {
    return Intl.message(
      'View all',
      name: 'home_appbar_view_all_quotes_button',
      desc: '',
      args: [],
    );
  }

  /// `Share quote`
  String get home_appbar_share_quote_button {
    return Intl.message(
      'Share quote',
      name: 'home_appbar_share_quote_button',
      desc: '',
      args: [],
    );
  }

  /// `Feelings come and go - your worth stays.`
  String get home_quote_fallback_one {
    return Intl.message(
      'Feelings come and go - your worth stays.',
      name: 'home_quote_fallback_one',
      desc: '',
      args: [],
    );
  }

  /// `Name the feeling, let it pass like a wave.`
  String get home_quote_fallback_two {
    return Intl.message(
      'Name the feeling, let it pass like a wave.',
      name: 'home_quote_fallback_two',
      desc: '',
      args: [],
    );
  }

  /// `Care for you - others catch the rhythm.`
  String get home_quote_fallback_three {
    return Intl.message(
      'Care for you - others catch the rhythm.',
      name: 'home_quote_fallback_three',
      desc: '',
      args: [],
    );
  }

  /// `Nothing is urgent about being human.`
  String get home_quote_fallback_four {
    return Intl.message(
      'Nothing is urgent about being human.',
      name: 'home_quote_fallback_four',
      desc: '',
      args: [],
    );
  }

  /// `Today's you is enough for today's step.`
  String get home_quote_fallback_five {
    return Intl.message(
      'Today\'s you is enough for today\'s step.',
      name: 'home_quote_fallback_five',
      desc: '',
      args: [],
    );
  }

  /// `Failed to share the quote. Please try again later.`
  String get home_failed_to_share_snackbar {
    return Intl.message(
      'Failed to share the quote. Please try again later.',
      name: 'home_failed_to_share_snackbar',
      desc: '',
      args: [],
    );
  }

  /// `How are you today`
  String get home_notes_widget_header {
    return Intl.message(
      'How are you today',
      name: 'home_notes_widget_header',
      desc: '',
      args: [],
    );
  }

  /// `Let us know what's on your mind`
  String get home_notes_widget_empty_header {
    return Intl.message(
      'Let us know what\'s on your mind',
      name: 'home_notes_widget_empty_header',
      desc: '',
      args: [],
    );
  }

  /// `You haven't shared what's on your mind today. Write a new journal entry to support your journey toward a better you.`
  String get home_notes_widget_empty_body {
    return Intl.message(
      'You haven\'t shared what\'s on your mind today. Write a new journal entry to support your journey toward a better you.',
      name: 'home_notes_widget_empty_body',
      desc: '',
      args: [],
    );
  }

  /// `Today's paths`
  String get home_paths_widget_header {
    return Intl.message(
      'Today\'s paths',
      name: 'home_paths_widget_header',
      desc: '',
      args: [],
    );
  }

  /// `No paths for today`
  String get home_paths_widget_empty_header {
    return Intl.message(
      'No paths for today',
      name: 'home_paths_widget_empty_header',
      desc: '',
      args: [],
    );
  }

  /// `You don’t have any events planned for today. Choose a Path that resonates with you and let it become part of your board’s journey`
  String get home_paths_widget_empty_body {
    return Intl.message(
      'You don’t have any events planned for today. Choose a Path that resonates with you and let it become part of your board’s journey',
      name: 'home_paths_widget_empty_body',
      desc: '',
      args: [],
    );
  }

  /// `Discover Wisdom stories`
  String get home_wisdom_stories_widget_header {
    return Intl.message(
      'Discover Wisdom stories',
      name: 'home_wisdom_stories_widget_header',
      desc: '',
      args: [],
    );
  }

  /// `View all stories`
  String get home_wisdom_stories_widget_view_all_button {
    return Intl.message(
      'View all stories',
      name: 'home_wisdom_stories_widget_view_all_button',
      desc: '',
      args: [],
    );
  }

  /// `Unlock your true potential`
  String get home_go_premium_banner_title {
    return Intl.message(
      'Unlock your true potential',
      name: 'home_go_premium_banner_title',
      desc: '',
      args: [],
    );
  }

  /// `Premium gives you unlimited journaling and AI guidance, together powerful tools to build new habits and grow every single day`
  String get home_go_premium_banner_body {
    return Intl.message(
      'Premium gives you unlimited journaling and AI guidance, together powerful tools to build new habits and grow every single day',
      name: 'home_go_premium_banner_body',
      desc: '',
      args: [],
    );
  }

  /// `Go Premium`
  String get home_go_premium_banner_button {
    return Intl.message(
      'Go Premium',
      name: 'home_go_premium_banner_button',
      desc: '',
      args: [],
    );
  }

  /// `Failed to complete the path. Please try again later.`
  String get home_path_completion_error_snackbar {
    return Intl.message(
      'Failed to complete the path. Please try again later.',
      name: 'home_path_completion_error_snackbar',
      desc: '',
      args: [],
    );
  }

  /// `Failed to restore the path. Please try again later.`
  String get home_path_restoration_error_snackbar {
    return Intl.message(
      'Failed to restore the path. Please try again later.',
      name: 'home_path_restoration_error_snackbar',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FHomeStrings> {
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
  Future<FHomeStrings> load(Locale locale) => FHomeStrings.load(locale);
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
