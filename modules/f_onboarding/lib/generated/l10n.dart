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

class FOnboardingStrings {
  FOnboardingStrings();

  static FOnboardingStrings? _current;

  static FOnboardingStrings get current {
    assert(
      _current != null,
      'No instance of FOnboardingStrings was loaded. Try to initialize the FOnboardingStrings delegate before accessing FOnboardingStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FOnboardingStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FOnboardingStrings();
      FOnboardingStrings._current = instance;

      return instance;
    });
  }

  static FOnboardingStrings of(BuildContext context) {
    final instance = FOnboardingStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FOnboardingStrings present in the widget tree. Did you add FOnboardingStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FOnboardingStrings? maybeOf(BuildContext context) {
    return Localizations.of<FOnboardingStrings>(context, FOnboardingStrings);
  }

  /// `Profile setup`
  String get onboarding_page_profile_title {
    return Intl.message(
      'Profile setup',
      name: 'onboarding_page_profile_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter your username`
  String get onboarding_page_profile_username_hint {
    return Intl.message(
      'Enter your username',
      name: 'onboarding_page_profile_username_hint',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get onboarding_page_profile_username_label {
    return Intl.message(
      'Username',
      name: 'onboarding_page_profile_username_label',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, =1{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String onboarding_page_profile_username_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'onboarding_page_profile_username_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Select your country`
  String get onboarding_page_profile_country_hint {
    return Intl.message(
      'Select your country',
      name: 'onboarding_page_profile_country_hint',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get onboarding_page_profile_country_label {
    return Intl.message(
      'Country',
      name: 'onboarding_page_profile_country_label',
      desc: '',
      args: [],
    );
  }

  /// `Belief system`
  String get onboarding_page_profile_belief_system_label {
    return Intl.message(
      'Belief system',
      name: 'onboarding_page_profile_belief_system_label',
      desc: '',
      args: [],
    );
  }

  /// `Select your belief system`
  String get onboarding_page_profile_belief_system_hint {
    return Intl.message(
      'Select your belief system',
      name: 'onboarding_page_profile_belief_system_hint',
      desc: '',
      args: [],
    );
  }

  /// `We will need this detail to provide you information about events in the calendar related to it`
  String get onboarding_page_profile_belief_system_helper {
    return Intl.message(
      'We will need this detail to provide you information about events in the calendar related to it',
      name: 'onboarding_page_profile_belief_system_helper',
      desc: '',
      args: [],
    );
  }

  /// `What brought you here today? (optional)`
  String get onboarding_page_profile_about_you_label {
    return Intl.message(
      'What brought you here today? (optional)',
      name: 'onboarding_page_profile_about_you_label',
      desc: '',
      args: [],
    );
  }

  /// `Share only what feels comfortable - this helps tailor your next small step.`
  String get onboarding_page_profile_about_you_hint {
    return Intl.message(
      'Share only what feels comfortable - this helps tailor your next small step.',
      name: 'onboarding_page_profile_about_you_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, =1{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String onboarding_page_profile_about_you_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'onboarding_page_profile_about_you_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Continue`
  String get onboarding_page_profile_button {
    return Intl.message(
      'Continue',
      name: 'onboarding_page_profile_button',
      desc: '',
      args: [],
    );
  }

  /// `Profile setup completed successfully!`
  String get onboarding_page_profile_success_snackbar {
    return Intl.message(
      'Profile setup completed successfully!',
      name: 'onboarding_page_profile_success_snackbar',
      desc: '',
      args: [],
    );
  }

  /// `Your goal`
  String get onboarding_page_goal_title {
    return Intl.message(
      'Your goal',
      name: 'onboarding_page_goal_title',
      desc: '',
      args: [],
    );
  }

  /// `What’s one part of yourself you want to care for today?`
  String get onboarding_page_goal_subtitle {
    return Intl.message(
      'What’s one part of yourself you want to care for today?',
      name: 'onboarding_page_goal_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get onboarding_page_back_button {
    return Intl.message(
      'Back',
      name: 'onboarding_page_back_button',
      desc: '',
      args: [],
    );
  }

  /// `Meet Your AI Compass`
  String get onboarding_page_third_step_title {
    return Intl.message(
      'Meet Your AI Compass',
      name: 'onboarding_page_third_step_title',
      desc: '',
      args: [],
    );
  }

  /// `Your calm guide in the app  to help you find direction`
  String get onboarding_page_third_step_description1 {
    return Intl.message(
      'Your calm guide in the app  to help you find direction',
      name: 'onboarding_page_third_step_description1',
      desc: '',
      args: [],
    );
  }

  /// `Whether you’re seeking inspiration through a Daily Quote, pausing for reflection with your Journal entries or looking for support by asking open questions - AI Compass is here for you.`
  String get onboarding_page_third_step_description2 {
    return Intl.message(
      'Whether you’re seeking inspiration through a Daily Quote, pausing for reflection with your Journal entries or looking for support by asking open questions - AI Compass is here for you.',
      name: 'onboarding_page_third_step_description2',
      desc: '',
      args: [],
    );
  }

  /// `We pair simple tools with mindful guidance so you can grow at your own pace and rhythm.`
  String get onboarding_page_third_step_description3 {
    return Intl.message(
      'We pair simple tools with mindful guidance so you can grow at your own pace and rhythm.',
      name: 'onboarding_page_third_step_description3',
      desc: '',
      args: [],
    );
  }

  /// `Compass Tone`
  String get onboarding_page_compass_personality_title {
    return Intl.message(
      'Compass Tone',
      name: 'onboarding_page_compass_personality_title',
      desc: '',
      args: [],
    );
  }

  /// `Pick how you’d like your Compass to guide you`
  String get onboarding_page_compass_personality_subtitle {
    return Intl.message(
      'Pick how you’d like your Compass to guide you',
      name: 'onboarding_page_compass_personality_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Your Safety and Privacy Are Always Protected`
  String get onboarding_page_fifth_step_title {
    return Intl.message(
      'Your Safety and Privacy Are Always Protected',
      name: 'onboarding_page_fifth_step_title',
      desc: '',
      args: [],
    );
  }

  /// `We understand that trust is the foundation of using our product. That’s why we make it clear what information is collected, how it is used, and who can see it.`
  String get onboarding_page_fifth_step_description1 {
    return Intl.message(
      'We understand that trust is the foundation of using our product. That’s why we make it clear what information is collected, how it is used, and who can see it.',
      name: 'onboarding_page_fifth_step_description1',
      desc: '',
      args: [],
    );
  }

  /// `All your data is protected with the highest privacy and security standards, so you can feel confident and safe while using the app.`
  String get onboarding_page_fifth_step_description2 {
    return Intl.message(
      'All your data is protected with the highest privacy and security standards, so you can feel confident and safe while using the app.',
      name: 'onboarding_page_fifth_step_description2',
      desc: '',
      args: [],
    );
  }

  /// `You are all set to start`
  String get onboarding_page_sixth_step_title {
    return Intl.message(
      'You are all set to start',
      name: 'onboarding_page_sixth_step_title',
      desc: '',
      args: [],
    );
  }

  /// `From now on, you carry a gentle guide - a reminder that clarity, balance, and calm are always within reach.`
  String get onboarding_page_sixth_step_description1 {
    return Intl.message(
      'From now on, you carry a gentle guide - a reminder that clarity, balance, and calm are always within reach.',
      name: 'onboarding_page_sixth_step_description1',
      desc: '',
      args: [],
    );
  }

  /// `Take a breath, feel the tide settle, and know this space is here for you. No pressure, just possibilities.`
  String get onboarding_page_sixth_step_description2 {
    return Intl.message(
      'Take a breath, feel the tide settle, and know this space is here for you. No pressure, just possibilities.',
      name: 'onboarding_page_sixth_step_description2',
      desc: '',
      args: [],
    );
  }

  /// `Whether you come back for a quick pause or a deeper reflection, Evolusea will meet you at your own rhythm.`
  String get onboarding_page_sixth_step_description3 {
    return Intl.message(
      'Whether you come back for a quick pause or a deeper reflection, Evolusea will meet you at your own rhythm.',
      name: 'onboarding_page_sixth_step_description3',
      desc: '',
      args: [],
    );
  }

  /// `And don’t worry, you can always edit your details anytime in your profile.`
  String get onboarding_page_sixth_step_description4 {
    return Intl.message(
      'And don’t worry, you can always edit your details anytime in your profile.',
      name: 'onboarding_page_sixth_step_description4',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FOnboardingStrings> {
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
  Future<FOnboardingStrings> load(Locale locale) =>
      FOnboardingStrings.load(locale);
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
