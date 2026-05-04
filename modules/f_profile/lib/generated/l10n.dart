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

class FProfileStrings {
  FProfileStrings();

  static FProfileStrings? _current;

  static FProfileStrings get current {
    assert(
      _current != null,
      'No instance of FProfileStrings was loaded. Try to initialize the FProfileStrings delegate before accessing FProfileStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FProfileStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FProfileStrings();
      FProfileStrings._current = instance;

      return instance;
    });
  }

  static FProfileStrings of(BuildContext context) {
    final instance = FProfileStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FProfileStrings present in the widget tree. Did you add FProfileStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FProfileStrings? maybeOf(BuildContext context) {
    return Localizations.of<FProfileStrings>(context, FProfileStrings);
  }

  /// `Settings`
  String get profile_page_title {
    return Intl.message(
      'Settings',
      name: 'profile_page_title',
      desc: '',
      args: [],
    );
  }

  /// `{name} {surname}`
  String profile_page_formated_username(Object name, Object surname) {
    return Intl.message(
      '$name $surname',
      name: 'profile_page_formated_username',
      desc: '',
      args: [name, surname],
    );
  }

  /// `Terms and conditions`
  String get profile_page_terms_and_conditions {
    return Intl.message(
      'Terms and conditions',
      name: 'profile_page_terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Privacy policy`
  String get profile_page_privacy_policy {
    return Intl.message(
      'Privacy policy',
      name: 'profile_page_privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Licenses`
  String get profile_page_licenses {
    return Intl.message(
      'Licenses',
      name: 'profile_page_licenses',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get profile_page_logout {
    return Intl.message(
      'Log out',
      name: 'profile_page_logout',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get profile_page_logout_confirmation_title {
    return Intl.message(
      'Log out',
      name: 'profile_page_logout_confirmation_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out?`
  String get profile_page_logout_confirmation_message {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'profile_page_logout_confirmation_message',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get profile_page_logout_confirmation_cancel {
    return Intl.message(
      'Cancel',
      name: 'profile_page_logout_confirmation_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get profile_page_logout_confirmation_confirm {
    return Intl.message(
      'Log out',
      name: 'profile_page_logout_confirmation_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get profile_page_delete_account {
    return Intl.message(
      'Delete account',
      name: 'profile_page_delete_account',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get profile_page_change_password {
    return Intl.message(
      'Change password',
      name: 'profile_page_change_password',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get profile_page_change_password_success {
    return Intl.message(
      'Password changed successfully',
      name: 'profile_page_change_password_success',
      desc: '',
      args: [],
    );
  }

  /// `Personal data`
  String get profile_page_personal_data {
    return Intl.message(
      'Personal data',
      name: 'profile_page_personal_data',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get profile_page_notifications {
    return Intl.message(
      'Notifications',
      name: 'profile_page_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Dark mode`
  String get profile_page_theme_switcher_title {
    return Intl.message(
      'Dark mode',
      name: 'profile_page_theme_switcher_title',
      desc: '',
      args: [],
    );
  }

  /// `Version {version}`
  String app_version(Object version) {
    return Intl.message(
      'Version $version',
      name: 'app_version',
      desc: '',
      args: [version],
    );
  }

  /// `Personal data`
  String get personal_details_page_title {
    return Intl.message(
      'Personal data',
      name: 'personal_details_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Description personal data`
  String get personal_details_page_description {
    return Intl.message(
      'Description personal data',
      name: 'personal_details_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get personal_details_page_field_name {
    return Intl.message(
      'Name',
      name: 'personal_details_page_field_name',
      desc: '',
      args: [],
    );
  }

  /// `Surname`
  String get personal_details_page_field_surname {
    return Intl.message(
      'Surname',
      name: 'personal_details_page_field_surname',
      desc: '',
      args: [],
    );
  }

  /// `Birth date`
  String get personal_details_page_field_birth_date {
    return Intl.message(
      'Birth date',
      name: 'personal_details_page_field_birth_date',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get personal_details_page_button_save {
    return Intl.message(
      'Save changes',
      name: 'personal_details_page_button_save',
      desc: '',
      args: [],
    );
  }

  /// `Personal details saved successfully!`
  String get personal_details_page_success_snackbar {
    return Intl.message(
      'Personal details saved successfully!',
      name: 'personal_details_page_success_snackbar',
      desc: '',
      args: [],
    );
  }

  /// `Belief system`
  String get belief_system_header_label {
    return Intl.message(
      'Belief system',
      name: 'belief_system_header_label',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country_header_label {
    return Intl.message(
      'Country',
      name: 'country_header_label',
      desc: '',
      args: [],
    );
  }

  /// `Get premium guidance`
  String get profile_page_premium {
    return Intl.message(
      'Get premium guidance',
      name: 'profile_page_premium',
      desc: '',
      args: [],
    );
  }

  /// `Failed to change Compass personality. Please try again.`
  String get change_compass_personality_page_error {
    return Intl.message(
      'Failed to change Compass personality. Please try again.',
      name: 'change_compass_personality_page_error',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get change_compass_personality_page_retry {
    return Intl.message(
      'Try again',
      name: 'change_compass_personality_page_retry',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get change_compass_personality_page_save_button {
    return Intl.message(
      'Save changes',
      name: 'change_compass_personality_page_save_button',
      desc: '',
      args: [],
    );
  }

  /// `You changed Compass personality`
  String get change_compass_personality_page_success {
    return Intl.message(
      'You changed Compass personality',
      name: 'change_compass_personality_page_success',
      desc: '',
      args: [],
    );
  }

  /// `Compass tone`
  String get change_compass_personality_page_title {
    return Intl.message(
      'Compass tone',
      name: 'change_compass_personality_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Failed to change goal. Please try again.`
  String get change_goal_page_error {
    return Intl.message(
      'Failed to change goal. Please try again.',
      name: 'change_goal_page_error',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get change_goal_page_retry {
    return Intl.message(
      'Try again',
      name: 'change_goal_page_retry',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get change_goal_page_save_button {
    return Intl.message(
      'Save changes',
      name: 'change_goal_page_save_button',
      desc: '',
      args: [],
    );
  }

  /// `You changed your goal`
  String get change_goal_page_success {
    return Intl.message(
      'You changed your goal',
      name: 'change_goal_page_success',
      desc: '',
      args: [],
    );
  }

  /// `Change your goal`
  String get change_goal_page_title {
    return Intl.message(
      'Change your goal',
      name: 'change_goal_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Max. {maxLength} characters`
  String edit_personal_data_page_about_you_helper(Object maxLength) {
    return Intl.message(
      'Max. $maxLength characters',
      name: 'edit_personal_data_page_about_you_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `This is an example of my description`
  String get edit_personal_data_page_about_you_hint {
    return Intl.message(
      'This is an example of my description',
      name: 'edit_personal_data_page_about_you_hint',
      desc: '',
      args: [],
    );
  }

  /// `About you (Optional)`
  String get edit_personal_data_page_about_you_label {
    return Intl.message(
      'About you (Optional)',
      name: 'edit_personal_data_page_about_you_label',
      desc: '',
      args: [],
    );
  }

  /// `Belief system`
  String get edit_personal_data_page_belief_system_label {
    return Intl.message(
      'Belief system',
      name: 'edit_personal_data_page_belief_system_label',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get edit_personal_data_page_country_label {
    return Intl.message(
      'Country',
      name: 'edit_personal_data_page_country_label',
      desc: '',
      args: [],
    );
  }

  /// `Failed to update personal data. Please try again.`
  String get edit_personal_data_page_error {
    return Intl.message(
      'Failed to update personal data. Please try again.',
      name: 'edit_personal_data_page_error',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get edit_personal_data_page_retry {
    return Intl.message(
      'Try again',
      name: 'edit_personal_data_page_retry',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get edit_personal_data_page_save_button {
    return Intl.message(
      'Save changes',
      name: 'edit_personal_data_page_save_button',
      desc: '',
      args: [],
    );
  }

  /// `Personal data updated`
  String get edit_personal_data_page_success {
    return Intl.message(
      'Personal data updated',
      name: 'edit_personal_data_page_success',
      desc: '',
      args: [],
    );
  }

  /// `Edit personal data`
  String get edit_personal_data_page_title {
    return Intl.message(
      'Edit personal data',
      name: 'edit_personal_data_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Max. {maxLength} characters`
  String edit_personal_data_page_username_helper(Object maxLength) {
    return Intl.message(
      'Max. $maxLength characters',
      name: 'edit_personal_data_page_username_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Username`
  String get edit_personal_data_page_username_label {
    return Intl.message(
      'Username',
      name: 'edit_personal_data_page_username_label',
      desc: '',
      args: [],
    );
  }

  /// `Change your goal`
  String get profile_page_change_goal {
    return Intl.message(
      'Change your goal',
      name: 'profile_page_change_goal',
      desc: '',
      args: [],
    );
  }

  /// `Change AI compass tone`
  String get profile_page_compass_tone {
    return Intl.message(
      'Change AI compass tone',
      name: 'profile_page_compass_tone',
      desc: '',
      args: [],
    );
  }

  /// `Contact`
  String get profile_page_contact {
    return Intl.message(
      'Contact',
      name: 'profile_page_contact',
      desc: '',
      args: [],
    );
  }

  /// `You have been successfully logged out`
  String get logged_out_success_message {
    return Intl.message(
      'You have been successfully logged out',
      name: 'logged_out_success_message',
      desc: '',
      args: [],
    );
  }

  /// `You have been logged out, but errors occurred`
  String get logged_out_failure_message {
    return Intl.message(
      'You have been logged out, but errors occurred',
      name: 'logged_out_failure_message',
      desc: '',
      args: [],
    );
  }

  /// `Up to 30 characters allowed: English letters, numbers, Thai characters, _ and -; cannot start with _ or -`
  String get invalid_username_message {
    return Intl.message(
      'Up to 30 characters allowed: English letters, numbers, Thai characters, _ and -; cannot start with _ or -',
      name: 'invalid_username_message',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't open store subscription page. Please head to the {storeName} to manage your subscription.`
  String profile_page_open_store_error(Object storeName) {
    return Intl.message(
      'Couldn\'t open store subscription page. Please head to the $storeName to manage your subscription.',
      name: 'profile_page_open_store_error',
      desc: '',
      args: [storeName],
    );
  }

  /// `App Store`
  String get profile_page_app_store {
    return Intl.message(
      'App Store',
      name: 'profile_page_app_store',
      desc: '',
      args: [],
    );
  }

  /// `Google Play`
  String get profile_page_google_play {
    return Intl.message(
      'Google Play',
      name: 'profile_page_google_play',
      desc: '',
      args: [],
    );
  }

  /// `Manage premium`
  String get profile_page_premium_manage_button_label {
    return Intl.message(
      'Manage premium',
      name: 'profile_page_premium_manage_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Get premium guidance`
  String get profile_page_premium_button_label {
    return Intl.message(
      'Get premium guidance',
      name: 'profile_page_premium_button_label',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FProfileStrings> {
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
  Future<FProfileStrings> load(Locale locale) => FProfileStrings.load(locale);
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
