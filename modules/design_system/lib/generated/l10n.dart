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

class DesignSystemStrings {
  DesignSystemStrings();

  static DesignSystemStrings? _current;

  static DesignSystemStrings get current {
    assert(
      _current != null,
      'No instance of DesignSystemStrings was loaded. Try to initialize the DesignSystemStrings delegate before accessing DesignSystemStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<DesignSystemStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = DesignSystemStrings();
      DesignSystemStrings._current = instance;

      return instance;
    });
  }

  static DesignSystemStrings of(BuildContext context) {
    final instance = DesignSystemStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of DesignSystemStrings present in the widget tree. Did you add DesignSystemStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static DesignSystemStrings? maybeOf(BuildContext context) {
    return Localizations.of<DesignSystemStrings>(context, DesignSystemStrings);
  }

  /// `Minimum 8 characters.`
  String get password_validation_rule_min_8_characters {
    return Intl.message(
      'Minimum 8 characters.',
      name: 'password_validation_rule_min_8_characters',
      desc: '',
      args: [],
    );
  }

  /// `At least one uppercase letter.`
  String get password_validation_rule_min_1_uppercase_letter {
    return Intl.message(
      'At least one uppercase letter.',
      name: 'password_validation_rule_min_1_uppercase_letter',
      desc: '',
      args: [],
    );
  }

  /// `At least one lowercase letter.`
  String get password_validation_rule_min_1_lowercase_letter {
    return Intl.message(
      'At least one lowercase letter.',
      name: 'password_validation_rule_min_1_lowercase_letter',
      desc: '',
      args: [],
    );
  }

  /// `At least one number.`
  String get password_validation_rule_min_1_number {
    return Intl.message(
      'At least one number.',
      name: 'password_validation_rule_min_1_number',
      desc: '',
      args: [],
    );
  }

  /// `At least one special character.`
  String get password_validation_rule_min_1_special_character {
    return Intl.message(
      'At least one special character.',
      name: 'password_validation_rule_min_1_special_character',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get dor_error_box_message {
    return Intl.message(
      'Something went wrong.',
      name: 'dor_error_box_message',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get dor_error_box_retry_button_label {
    return Intl.message(
      'Try again',
      name: 'dor_error_box_retry_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get dor_step_indicator_subpage_next {
    return Intl.message(
      'Next',
      name: 'dor_step_indicator_subpage_next',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get dor_step_indicator_subpage_finish {
    return Intl.message(
      'Finish',
      name: 'dor_step_indicator_subpage_finish',
      desc: '',
      args: [],
    );
  }

  /// `Step {currentStep}/{totalSteps}`
  String dor_step_indicator_subpage_step_count(
    Object currentStep,
    Object totalSteps,
  ) {
    return Intl.message(
      'Step $currentStep/$totalSteps',
      name: 'dor_step_indicator_subpage_step_count',
      desc: '',
      args: [currentStep, totalSteps],
    );
  }

  /// `Loading animation`
  String get dor_loading_box_accessibility_label {
    return Intl.message(
      'Loading animation',
      name: 'dor_loading_box_accessibility_label',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Google`
  String get google_sign_in_button_semantics_label {
    return Intl.message(
      'Sign in with Google',
      name: 'google_sign_in_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Apple`
  String get apple_sign_in_button_semantics_label {
    return Intl.message(
      'Sign in with Apple',
      name: 'apple_sign_in_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get generic_error_snackbar_message {
    return Intl.message(
      'Something went wrong.',
      name: 'generic_error_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection`
  String get webview_page_no_internet_connection_message {
    return Intl.message(
      'No internet connection',
      name: 'webview_page_no_internet_connection_message',
      desc: '',
      args: [],
    );
  }

  /// `Unable to open the external browser for the specified URL:\n{url}\nWebsite address is copied to the clipboard. Please open it manually.`
  String webview_page_failed_to_load_website_message(Object url) {
    return Intl.message(
      'Unable to open the external browser for the specified URL:\n$url\nWebsite address is copied to the clipboard. Please open it manually.',
      name: 'webview_page_failed_to_load_website_message',
      desc: '',
      args: [url],
    );
  }

  /// `Content can’t be displayed in the app. Redirecting to the external browser.`
  String get webview_page_webview_unavailable_message {
    return Intl.message(
      'Content can’t be displayed in the app. Redirecting to the external browser.',
      name: 'webview_page_webview_unavailable_message',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get webview_page_error_message {
    return Intl.message(
      'Something went wrong.',
      name: 'webview_page_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Navigate back`
  String get dor_top_app_bar_navigate_before_label {
    return Intl.message(
      'Navigate back',
      name: 'dor_top_app_bar_navigate_before_label',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get dor_top_app_bar_close_icon_label {
    return Intl.message(
      'Close',
      name: 'dor_top_app_bar_close_icon_label',
      desc: '',
      args: [],
    );
  }

  /// `Select belief system`
  String get belief_system_modal_title {
    return Intl.message(
      'Select belief system',
      name: 'belief_system_modal_title',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get belief_system_modal_button_label {
    return Intl.message(
      'Confirm',
      name: 'belief_system_modal_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Belief system selected`
  String get belief_system_snackbar_title {
    return Intl.message(
      'Belief system selected',
      name: 'belief_system_snackbar_title',
      desc: '',
      args: [],
    );
  }

  /// `Select country`
  String get country_code_modal_title {
    return Intl.message(
      'Select country',
      name: 'country_code_modal_title',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get country_code_modal_button_label {
    return Intl.message(
      'Confirm',
      name: 'country_code_modal_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Country selected`
  String get country_code_snackbar_title {
    return Intl.message(
      'Country selected',
      name: 'country_code_snackbar_title',
      desc: '',
      args: [],
    );
  }

  /// `Find your country`
  String get country_code_modal_search_hint {
    return Intl.message(
      'Find your country',
      name: 'country_code_modal_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `No results found`
  String get country_code_modal_no_results_title {
    return Intl.message(
      'No results found',
      name: 'country_code_modal_no_results_title',
      desc: '',
      args: [],
    );
  }

  /// `Check your typed name of the country or try to search for a different one`
  String get country_code_modal_no_results_subtitle {
    return Intl.message(
      'Check your typed name of the country or try to search for a different one',
      name: 'country_code_modal_no_results_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get generic_language_name_english {
    return Intl.message(
      'English',
      name: 'generic_language_name_english',
      desc: '',
      args: [],
    );
  }

  /// `Thai`
  String get generic_language_name_thai {
    return Intl.message(
      'Thai',
      name: 'generic_language_name_thai',
      desc: '',
      args: [],
    );
  }

  /// `Indonesian`
  String get generic_language_name_indonesian {
    return Intl.message(
      'Indonesian',
      name: 'generic_language_name_indonesian',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get dor_step_indicator_subpage_continue {
    return Intl.message(
      'Continue',
      name: 'dor_step_indicator_subpage_continue',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get dor_step_indicator_subpage_back {
    return Intl.message(
      'Back',
      name: 'dor_step_indicator_subpage_back',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get dor_step_indicator_subpage_complete {
    return Intl.message(
      'Complete',
      name: 'dor_step_indicator_subpage_complete',
      desc: '',
      args: [],
    );
  }

  /// `Selected mood:`
  String get note_list_tile_title {
    return Intl.message(
      'Selected mood:',
      name: 'note_list_tile_title',
      desc: '',
      args: [],
    );
  }

  /// `{itemsCount} {itemsCount, plural, one {result} other {results}} displayed`
  String dor_paginated_page_items_counter(num itemsCount) {
    return Intl.message(
      '$itemsCount ${Intl.plural(itemsCount, one: 'result', other: 'results')} displayed',
      name: 'dor_paginated_page_items_counter',
      desc: '',
      args: [itemsCount],
    );
  }

  /// `5 minutes`
  String get time_to_read_5_minutes {
    return Intl.message(
      '5 minutes',
      name: 'time_to_read_5_minutes',
      desc: '',
      args: [],
    );
  }

  /// `10 minutes`
  String get time_to_read_10_minutes {
    return Intl.message(
      '10 minutes',
      name: 'time_to_read_10_minutes',
      desc: '',
      args: [],
    );
  }

  /// `20 minutes`
  String get time_to_read_20_minutes {
    return Intl.message(
      '20 minutes',
      name: 'time_to_read_20_minutes',
      desc: '',
      args: [],
    );
  }

  /// `Over 20 minutes`
  String get time_to_read_over_20_minutes {
    return Intl.message(
      'Over 20 minutes',
      name: 'time_to_read_over_20_minutes',
      desc: '',
      args: [],
    );
  }

  /// `Confirm date`
  String get date_picker_button_label {
    return Intl.message(
      'Confirm date',
      name: 'date_picker_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Select date`
  String get date_picker_title {
    return Intl.message(
      'Select date',
      name: 'date_picker_title',
      desc: '',
      args: [],
    );
  }

  /// `Confirm mood`
  String get mood_bottom_sheet_button_label {
    return Intl.message(
      'Confirm mood',
      name: 'mood_bottom_sheet_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Select mood`
  String get mood_bottom_sheet_title {
    return Intl.message(
      'Select mood',
      name: 'mood_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting`
  String get path_details_page_awaiting_path_status_label {
    return Intl.message(
      'Awaiting',
      name: 'path_details_page_awaiting_path_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get path_details_page_completed_path_status_label {
    return Intl.message(
      'Completed',
      name: 'path_details_page_completed_path_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Overdue`
  String get path_details_page_overdue_path_status_label {
    return Intl.message(
      'Overdue',
      name: 'path_details_page_overdue_path_status_label',
      desc: '',
      args: [],
    );
  }

  /// `Show path details`
  String get path_item_tap_hint {
    return Intl.message(
      'Show path details',
      name: 'path_item_tap_hint',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get path_action_restore_label {
    return Intl.message(
      'Restore',
      name: 'path_action_restore_label',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get path_action_complete_label {
    return Intl.message(
      'Complete',
      name: 'path_action_complete_label',
      desc: '',
      args: [],
    );
  }

  /// `You’ve reached the daily limit of your free plan.`
  String get go_premium_banner_title {
    return Intl.message(
      'You’ve reached the daily limit of your free plan.',
      name: 'go_premium_banner_title',
      desc: '',
      args: [],
    );
  }

  /// ` Go Premium`
  String get go_premium_banner_title_bold {
    return Intl.message(
      ' Go Premium',
      name: 'go_premium_banner_title_bold',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<DesignSystemStrings> {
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
  Future<DesignSystemStrings> load(Locale locale) =>
      DesignSystemStrings.load(locale);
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
