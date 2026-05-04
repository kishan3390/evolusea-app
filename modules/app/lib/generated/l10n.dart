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

class AppStrings {
  AppStrings();

  static AppStrings? _current;

  static AppStrings get current {
    assert(
      _current != null,
      'No instance of AppStrings was loaded. Try to initialize the AppStrings delegate before accessing AppStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppStrings();
      AppStrings._current = instance;

      return instance;
    });
  }

  static AppStrings of(BuildContext context) {
    final instance = AppStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of AppStrings present in the widget tree. Did you add AppStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static AppStrings? maybeOf(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings);
  }

  /// `Something went wrong…`
  String get generic_error_page_message {
    return Intl.message(
      'Something went wrong…',
      name: 'generic_error_page_message',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection`
  String get generic_error_page_internet_connection_message {
    return Intl.message(
      'No internet connection',
      name: 'generic_error_page_internet_connection_message',
      desc: '',
      args: [],
    );
  }

  /// `Please check your network and try again.`
  String get generic_error_page_internet_connection_subtitle {
    return Intl.message(
      'Please check your network and try again.',
      name: 'generic_error_page_internet_connection_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get generic_error_page_refresh_button_label {
    return Intl.message(
      'Try again',
      name: 'generic_error_page_refresh_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Unable to resolve the issue?`
  String get generic_error_page_contact_prompt {
    return Intl.message(
      'Unable to resolve the issue?',
      name: 'generic_error_page_contact_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get generic_error_page_contact_button_label {
    return Intl.message(
      'Contact us',
      name: 'generic_error_page_contact_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get generic_error_page_log_out_button_label {
    return Intl.message(
      'Log out',
      name: 'generic_error_page_log_out_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get generic_error_page_log_out_dialog_title {
    return Intl.message(
      'Log out',
      name: 'generic_error_page_log_out_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out from your current account?`
  String get generic_error_page_log_out_dialog_message {
    return Intl.message(
      'Are you sure you want to log out from your current account?',
      name: 'generic_error_page_log_out_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get generic_error_page_log_out_dialog_cancel_button_label {
    return Intl.message(
      'Cancel',
      name: 'generic_error_page_log_out_dialog_cancel_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Yes, log out`
  String get generic_error_page_log_out_dialog_confirm_button_label {
    return Intl.message(
      'Yes, log out',
      name: 'generic_error_page_log_out_dialog_confirm_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get bottom_navigation_bar_home_label {
    return Intl.message(
      'Home',
      name: 'bottom_navigation_bar_home_label',
      desc: '',
      args: [],
    );
  }

  /// `Journal`
  String get bottom_navigation_bar_journal_label {
    return Intl.message(
      'Journal',
      name: 'bottom_navigation_bar_journal_label',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get bottom_navigation_bar_account_label {
    return Intl.message(
      'Account',
      name: 'bottom_navigation_bar_account_label',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get journal_page_notes_tab_label {
    return Intl.message(
      'Notes',
      name: 'journal_page_notes_tab_label',
      desc: '',
      args: [],
    );
  }

  /// `Paths`
  String get journal_page_paths_tab_label {
    return Intl.message(
      'Paths',
      name: 'journal_page_paths_tab_label',
      desc: '',
      args: [],
    );
  }

  /// `Journal`
  String get journal_page_title {
    return Intl.message(
      'Journal',
      name: 'journal_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Boards`
  String get bottom_navigation_bar_boards_label {
    return Intl.message(
      'Boards',
      name: 'bottom_navigation_bar_boards_label',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppStrings> {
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
  Future<AppStrings> load(Locale locale) => AppStrings.load(locale);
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
