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

class FCompassStrings {
  FCompassStrings();

  static FCompassStrings? _current;

  static FCompassStrings get current {
    assert(
      _current != null,
      'No instance of FCompassStrings was loaded. Try to initialize the FCompassStrings delegate before accessing FCompassStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FCompassStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FCompassStrings();
      FCompassStrings._current = instance;

      return instance;
    });
  }

  static FCompassStrings of(BuildContext context) {
    final instance = FCompassStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FCompassStrings present in the widget tree. Did you add FCompassStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FCompassStrings? maybeOf(BuildContext context) {
    return Localizations.of<FCompassStrings>(context, FCompassStrings);
  }

  /// `AI Compass`
  String get initialization_page_title {
    return Intl.message(
      'AI Compass',
      name: 'initialization_page_title',
      desc: '',
      args: [],
    );
  }

  /// `AI Compass`
  String get select_intention_top_app_bar_title {
    return Intl.message(
      'AI Compass',
      name: 'select_intention_top_app_bar_title',
      desc: '',
      args: [],
    );
  }

  /// `AI Compass`
  String get select_topic_page_title {
    return Intl.message(
      'AI Compass',
      name: 'select_topic_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat_page_title {
    return Intl.message('Chat', name: 'chat_page_title', desc: '', args: []);
  }

  /// `That didn't work`
  String get chat_page_error_title {
    return Intl.message(
      'That didn\'t work',
      name: 'chat_page_error_title',
      desc: '',
      args: [],
    );
  }

  /// `Try again or come back later`
  String get chat_page_error_description {
    return Intl.message(
      'Try again or come back later',
      name: 'chat_page_error_description',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get chat_page_error_button {
    return Intl.message(
      'Try again',
      name: 'chat_page_error_button',
      desc: '',
      args: [],
    );
  }

  /// `Which intention feels right today?`
  String get select_intention_page_header {
    return Intl.message(
      'Which intention feels right today?',
      name: 'select_intention_page_header',
      desc: '',
      args: [],
    );
  }

  /// `It tells AI Compass what matters now, so the guidance matches your moment.`
  String get select_intention_page_description {
    return Intl.message(
      'It tells AI Compass what matters now, so the guidance matches your moment.',
      name: 'select_intention_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get intention_balance_title {
    return Intl.message(
      'Balance',
      name: 'intention_balance_title',
      desc: '',
      args: [],
    );
  }

  /// `Care for body, mind and spirit as one`
  String get intention_balance_description {
    return Intl.message(
      'Care for body, mind and spirit as one',
      name: 'intention_balance_description',
      desc: '',
      args: [],
    );
  }

  /// `Evolution`
  String get intention_evolution_title {
    return Intl.message(
      'Evolution',
      name: 'intention_evolution_title',
      desc: '',
      args: [],
    );
  }

  /// `Grow at your own pace`
  String get intention_evolution_description {
    return Intl.message(
      'Grow at your own pace',
      name: 'intention_evolution_description',
      desc: '',
      args: [],
    );
  }

  /// `Harmony`
  String get intention_harmony_title {
    return Intl.message(
      'Harmony',
      name: 'intention_harmony_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose rhythm that invite calm`
  String get intention_harmony_description {
    return Intl.message(
      'Choose rhythm that invite calm',
      name: 'intention_harmony_description',
      desc: '',
      args: [],
    );
  }

  /// `Self-awareness`
  String get intention_self_awareness_title {
    return Intl.message(
      'Self-awareness',
      name: 'intention_self_awareness_title',
      desc: '',
      args: [],
    );
  }

  /// `Notice what’s true for you right now`
  String get intention_self_awareness_description {
    return Intl.message(
      'Notice what’s true for you right now',
      name: 'intention_self_awareness_description',
      desc: '',
      args: [],
    );
  }

  /// `Wisdom`
  String get intention_wisdom_title {
    return Intl.message(
      'Wisdom',
      name: 'intention_wisdom_title',
      desc: '',
      args: [],
    );
  }

  /// `Stay curious and choose with clarity`
  String get intention_wisdom_description {
    return Intl.message(
      'Stay curious and choose with clarity',
      name: 'intention_wisdom_description',
      desc: '',
      args: [],
    );
  }

  /// `Explore`
  String get intention_explore_title {
    return Intl.message(
      'Explore',
      name: 'intention_explore_title',
      desc: '',
      args: [],
    );
  }

  /// `We’ll keep it open and guide you`
  String get intention_explore_description {
    return Intl.message(
      'We’ll keep it open and guide you',
      name: 'intention_explore_description',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get select_intention_continue_button_text {
    return Intl.message(
      'Continue',
      name: 'select_intention_continue_button_text',
      desc: '',
      args: [],
    );
  }

  /// `What would you like to talk about?`
  String get select_topic_page_header {
    return Intl.message(
      'What would you like to talk about?',
      name: 'select_topic_page_header',
      desc: '',
      args: [],
    );
  }

  /// `AI Compass`
  String get compass_floating_action_button_label {
    return Intl.message(
      'AI Compass',
      name: 'compass_floating_action_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Could not open compass chat. Please try again later.`
  String get compass_floating_action_button_error_snackbar_message {
    return Intl.message(
      'Could not open compass chat. Please try again later.',
      name: 'compass_floating_action_button_error_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Ask an open question`
  String get topic_open_question_title {
    return Intl.message(
      'Ask an open question',
      name: 'topic_open_question_title',
      desc: '',
      args: [],
    );
  }

  /// `Your personal note`
  String get topic_note_title {
    return Intl.message(
      'Your personal note',
      name: 'topic_note_title',
      desc: '',
      args: [],
    );
  }

  /// `You don't have any notes in your Journal`
  String get topic_note_disabled_description {
    return Intl.message(
      'You don\'t have any notes in your Journal',
      name: 'topic_note_disabled_description',
      desc: '',
      args: [],
    );
  }

  /// `Add one`
  String get topic_note_disabled_action_title {
    return Intl.message(
      'Add one',
      name: 'topic_note_disabled_action_title',
      desc: '',
      args: [],
    );
  }

  /// `Today's calendar event`
  String get topic_calendar_event_title {
    return Intl.message(
      'Today\'s calendar event',
      name: 'topic_calendar_event_title',
      desc: '',
      args: [],
    );
  }

  /// `There are no events for today`
  String get topic_calendar_event_disabled_description {
    return Intl.message(
      'There are no events for today',
      name: 'topic_calendar_event_disabled_description',
      desc: '',
      args: [],
    );
  }

  /// `Start conversation`
  String get select_topic_start_conversation_button_text {
    return Intl.message(
      'Start conversation',
      name: 'select_topic_start_conversation_button_text',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get select_topic_continue_button_text {
    return Intl.message(
      'Continue',
      name: 'select_topic_continue_button_text',
      desc: '',
      args: [],
    );
  }

  /// `Select notes`
  String get select_notes_bottom_sheet_title {
    return Intl.message(
      'Select notes',
      name: 'select_notes_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Start conversation`
  String get select_notes_bottom_sheet_button {
    return Intl.message(
      'Start conversation',
      name: 'select_notes_bottom_sheet_button',
      desc: '',
      args: [],
    );
  }

  /// `Your selected intention:`
  String get chat_intention_label {
    return Intl.message(
      'Your selected intention:',
      name: 'chat_intention_label',
      desc: '',
      args: [],
    );
  }

  /// `Your selected topic:`
  String get chat_topic_label {
    return Intl.message(
      'Your selected topic:',
      name: 'chat_topic_label',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat_page_top_app_bar_title {
    return Intl.message(
      'Chat',
      name: 'chat_page_top_app_bar_title',
      desc: '',
      args: [],
    );
  }

  /// `Continue previous chat?`
  String get continue_chat_bottom_sheet_title {
    return Intl.message(
      'Continue previous chat?',
      name: 'continue_chat_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `You have currently ongoing chat with AI Compass. You can continue it or start a new one.`
  String get continue_chat_bottom_sheet_description {
    return Intl.message(
      'You have currently ongoing chat with AI Compass. You can continue it or start a new one.',
      name: 'continue_chat_bottom_sheet_description',
      desc: '',
      args: [],
    );
  }

  /// `Start a new one`
  String get continue_chat_bottom_sheet_start_new_button {
    return Intl.message(
      'Start a new one',
      name: 'continue_chat_bottom_sheet_start_new_button',
      desc: '',
      args: [],
    );
  }

  /// `Yes, continue`
  String get continue_chat_bottom_sheet_continue_button {
    return Intl.message(
      'Yes, continue',
      name: 'continue_chat_bottom_sheet_continue_button',
      desc: '',
      args: [],
    );
  }

  /// `Message…`
  String get chat_input_message_hint {
    return Intl.message(
      'Message…',
      name: 'chat_input_message_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get chat_send_message_button_semantics_label {
    return Intl.message(
      'Send',
      name: 'chat_send_message_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Close chat`
  String get close_chat_button {
    return Intl.message(
      'Close chat',
      name: 'close_chat_button',
      desc: '',
      args: [],
    );
  }

  /// `Start conversation`
  String get select_paths_bottom_sheet_button {
    return Intl.message(
      'Start conversation',
      name: 'select_paths_bottom_sheet_button',
      desc: '',
      args: [],
    );
  }

  /// `Select path`
  String get select_paths_bottom_sheet_title {
    return Intl.message(
      'Select path',
      name: 'select_paths_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Daily quote`
  String get topic_daily_quote_title {
    return Intl.message(
      'Daily quote',
      name: 'topic_daily_quote_title',
      desc: '',
      args: [],
    );
  }

  /// `Add one`
  String get topic_path_disabled_action_title {
    return Intl.message(
      'Add one',
      name: 'topic_path_disabled_action_title',
      desc: '',
      args: [],
    );
  }

  /// `You don't have any paths in your Journal`
  String get topic_path_disabled_description {
    return Intl.message(
      'You don\'t have any paths in your Journal',
      name: 'topic_path_disabled_description',
      desc: '',
      args: [],
    );
  }

  /// `Your path item`
  String get topic_path_title {
    return Intl.message(
      'Your path item',
      name: 'topic_path_title',
      desc: '',
      args: [],
    );
  }

  /// `AI Compass limit reached`
  String get compass_limit_reached_bottom_sheet_title {
    return Intl.message(
      'AI Compass limit reached',
      name: 'compass_limit_reached_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `You’ve reached the limit of AI Compass chats available on your Free plan. Upgrade to Premium to get unlimited access.`
  String get compass_limit_reached_bottom_sheet_description {
    return Intl.message(
      'You’ve reached the limit of AI Compass chats available on your Free plan. Upgrade to Premium to get unlimited access.',
      name: 'compass_limit_reached_bottom_sheet_description',
      desc: '',
      args: [],
    );
  }

  /// `Go Premium`
  String get compass_limit_reached_bottom_sheet_button {
    return Intl.message(
      'Go Premium',
      name: 'compass_limit_reached_bottom_sheet_button',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FCompassStrings> {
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
  Future<FCompassStrings> load(Locale locale) => FCompassStrings.load(locale);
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
