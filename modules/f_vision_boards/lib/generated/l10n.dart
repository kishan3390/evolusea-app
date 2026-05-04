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

class FVisionBoardsStrings {
  FVisionBoardsStrings();

  static FVisionBoardsStrings? _current;

  static FVisionBoardsStrings get current {
    assert(
      _current != null,
      'No instance of FVisionBoardsStrings was loaded. Try to initialize the FVisionBoardsStrings delegate before accessing FVisionBoardsStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FVisionBoardsStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FVisionBoardsStrings();
      FVisionBoardsStrings._current = instance;

      return instance;
    });
  }

  static FVisionBoardsStrings of(BuildContext context) {
    final instance = FVisionBoardsStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FVisionBoardsStrings present in the widget tree. Did you add FVisionBoardsStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FVisionBoardsStrings? maybeOf(BuildContext context) {
    return Localizations.of<FVisionBoardsStrings>(
      context,
      FVisionBoardsStrings,
    );
  }

  /// `Vision Boards`
  String get boards_page_title {
    return Intl.message(
      'Vision Boards',
      name: 'boards_page_title',
      desc: '',
      args: [],
    );
  }

  /// `{itemsCount} {itemsCount, plural, one {Board} other {Boards}} created`
  String boards_page_subtitle(num itemsCount) {
    return Intl.message(
      '$itemsCount ${Intl.plural(itemsCount, one: 'Board', other: 'Boards')} created',
      name: 'boards_page_subtitle',
      desc: '',
      args: [itemsCount],
    );
  }

  /// `No boards yet`
  String get boards_page_empty_state_title {
    return Intl.message(
      'No boards yet',
      name: 'boards_page_empty_state_title',
      desc: '',
      args: [],
    );
  }

  /// `Create a new vision board and build your unique story over time.`
  String get boards_page_empty_state_description {
    return Intl.message(
      'Create a new vision board and build your unique story over time.',
      name: 'boards_page_empty_state_description',
      desc: '',
      args: [],
    );
  }

  /// `{itemsCount} {itemsCount, plural, one {item} other {items}}`
  String boards_page_list_item_items_count(num itemsCount) {
    return Intl.message(
      '$itemsCount ${Intl.plural(itemsCount, one: 'item', other: 'items')}',
      name: 'boards_page_list_item_items_count',
      desc: '',
      args: [itemsCount],
    );
  }

  /// `Create a new board`
  String get boards_page_create_new_board_button_label {
    return Intl.message(
      'Create a new board',
      name: 'boards_page_create_new_board_button_label',
      desc: '',
      args: [],
    );
  }

  /// `New board`
  String get new_vision_board_page_title {
    return Intl.message(
      'New board',
      name: 'new_vision_board_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Edit board`
  String get edit_vision_board_page_title {
    return Intl.message(
      'Edit board',
      name: 'edit_vision_board_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get new_vision_board_page_trailing_icon_semantics_label {
    return Intl.message(
      'Close',
      name: 'new_vision_board_page_trailing_icon_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get new_vision_board_form_title_field_label {
    return Intl.message(
      'Title',
      name: 'new_vision_board_form_title_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your board's title`
  String get new_vision_board_form_title_field_hint {
    return Intl.message(
      'Enter your board\'s title',
      name: 'new_vision_board_form_title_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, one{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_vision_board_form_title_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_vision_board_form_title_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Description (optional)`
  String get new_vision_board_form_description_field_label {
    return Intl.message(
      'Description (optional)',
      name: 'new_vision_board_form_description_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Describe your board`
  String get new_vision_board_form_description_field_hint {
    return Intl.message(
      'Describe your board',
      name: 'new_vision_board_form_description_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, one{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_vision_board_form_description_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_vision_board_form_description_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Save new board`
  String get new_vision_board_form_submit_button_label {
    return Intl.message(
      'Save new board',
      name: 'new_vision_board_form_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get edit_vision_board_form_submit_button_label {
    return Intl.message(
      'Save changes',
      name: 'edit_vision_board_form_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with adding your board`
  String get new_vision_board_page_failure_snackbar_message {
    return Intl.message(
      'There was a problem with adding your board',
      name: 'new_vision_board_page_failure_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Discard this board?`
  String get new_vision_board_page_discard_changes_dialog_title {
    return Intl.message(
      'Discard this board?',
      name: 'new_vision_board_page_discard_changes_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `If you do it now, your input will be lost. You can keep editing instead.`
  String get new_vision_board_page_discard_changes_dialog_message {
    return Intl.message(
      'If you do it now, your input will be lost. You can keep editing instead.',
      name: 'new_vision_board_page_discard_changes_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Keep adding`
  String get new_vision_board_page_discard_changes_dialog_action_cancel {
    return Intl.message(
      'Keep adding',
      name: 'new_vision_board_page_discard_changes_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, discard`
  String get new_vision_board_page_discard_changes_dialog_action_discard {
    return Intl.message(
      'Yes, discard',
      name: 'new_vision_board_page_discard_changes_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `Board added successfully`
  String get vision_board_added_snackbar_message {
    return Intl.message(
      'Board added successfully',
      name: 'vision_board_added_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get new_vision_board_page_about_section_title {
    return Intl.message(
      'About',
      name: 'new_vision_board_page_about_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Paths`
  String get new_vision_board_form_paths_section_title {
    return Intl.message(
      'Paths',
      name: 'new_vision_board_form_paths_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose a Path that resonates with you and let it become part of your board’s journey.`
  String get new_vision_board_form_paths_section_description {
    return Intl.message(
      'Choose a Path that resonates with you and let it become part of your board’s journey.',
      name: 'new_vision_board_form_paths_section_description',
      desc: '',
      args: [],
    );
  }

  /// `Select paths`
  String get new_vision_board_form_paths_section_button_label {
    return Intl.message(
      'Select paths',
      name: 'new_vision_board_form_paths_section_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get new_vision_board_form_notes_section_title {
    return Intl.message(
      'Notes',
      name: 'new_vision_board_form_notes_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Place what’s been on your mind lately onto your board to give your space more meaning.`
  String get new_vision_board_form_notes_section_description {
    return Intl.message(
      'Place what’s been on your mind lately onto your board to give your space more meaning.',
      name: 'new_vision_board_form_notes_section_description',
      desc: '',
      args: [],
    );
  }

  /// `Select notes`
  String get new_vision_board_form_notes_section_button_label {
    return Intl.message(
      'Select notes',
      name: 'new_vision_board_form_notes_section_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Wisdom stories`
  String get new_vision_board_form_wisdom_stories_section_title {
    return Intl.message(
      'Wisdom stories',
      name: 'new_vision_board_form_wisdom_stories_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Place what’s been on your mind lately onto your board to give your space more meaning.`
  String get new_vision_board_form_wisdom_stories_section_description {
    return Intl.message(
      'Place what’s been on your mind lately onto your board to give your space more meaning.',
      name: 'new_vision_board_form_wisdom_stories_section_description',
      desc: '',
      args: [],
    );
  }

  /// `Select stories`
  String get new_vision_board_form_wisdom_stories_section_button_label {
    return Intl.message(
      'Select stories',
      name: 'new_vision_board_form_wisdom_stories_section_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Edit stories`
  String get new_vision_board_form_wisdom_stories_section_button_edit_label {
    return Intl.message(
      'Edit stories',
      name: 'new_vision_board_form_wisdom_stories_section_button_edit_label',
      desc: '',
      args: [],
    );
  }

  /// `Include more stories`
  String get new_vision_board_form_wisdom_stories_section_include_more_button {
    return Intl.message(
      'Include more stories',
      name: 'new_vision_board_form_wisdom_stories_section_include_more_button',
      desc: '',
      args: [],
    );
  }

  /// `Edit stories`
  String get new_vision_board_form_wisdom_stories_section_edit_button {
    return Intl.message(
      'Edit stories',
      name: 'new_vision_board_form_wisdom_stories_section_edit_button',
      desc: '',
      args: [],
    );
  }

  /// `Edit notes`
  String get new_vision_board_form_notes_section_button_edit_label {
    return Intl.message(
      'Edit notes',
      name: 'new_vision_board_form_notes_section_button_edit_label',
      desc: '',
      args: [],
    );
  }

  /// `Include more notes`
  String get new_vision_board_form_notes_section_include_more_button {
    return Intl.message(
      'Include more notes',
      name: 'new_vision_board_form_notes_section_include_more_button',
      desc: '',
      args: [],
    );
  }

  /// `Edit notes`
  String get new_vision_board_form_notes_section_edit_button {
    return Intl.message(
      'Edit notes',
      name: 'new_vision_board_form_notes_section_edit_button',
      desc: '',
      args: [],
    );
  }

  /// `Edit paths`
  String get new_vision_board_form_paths_section_button_edit_label {
    return Intl.message(
      'Edit paths',
      name: 'new_vision_board_form_paths_section_button_edit_label',
      desc: '',
      args: [],
    );
  }

  /// `Select paths`
  String get select_multiple_paths_bottom_sheet_title {
    return Intl.message(
      'Select paths',
      name: 'select_multiple_paths_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get select_multiple_paths_bottom_sheet_close {
    return Intl.message(
      'Close',
      name: 'select_multiple_paths_bottom_sheet_close',
      desc: '',
      args: [],
    );
  }

  /// `Clear all`
  String get select_multiple_paths_bottom_sheet_clear_all {
    return Intl.message(
      'Clear all',
      name: 'select_multiple_paths_bottom_sheet_clear_all',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get select_multiple_paths_bottom_sheet_confirm {
    return Intl.message(
      'Confirm',
      name: 'select_multiple_paths_bottom_sheet_confirm',
      desc: '',
      args: [],
    );
  }

  /// `You have currently selected:`
  String get select_multiple_paths_bottom_sheet_selected_count_prefix {
    return Intl.message(
      'You have currently selected:',
      name: 'select_multiple_paths_bottom_sheet_selected_count_prefix',
      desc: '',
      args: [],
    );
  }

  /// `{count} {count, plural, one {path} other {paths}}`
  String select_multiple_paths_bottom_sheet_selected_count_suffix(num count) {
    return Intl.message(
      '$count ${Intl.plural(count, one: 'path', other: 'paths')}',
      name: 'select_multiple_paths_bottom_sheet_selected_count_suffix',
      desc: '',
      args: [count],
    );
  }

  /// `Today's paths`
  String get select_multiple_paths_bottom_sheet_today_paths {
    return Intl.message(
      'Today\'s paths',
      name: 'select_multiple_paths_bottom_sheet_today_paths',
      desc: '',
      args: [],
    );
  }

  /// `Future paths`
  String get select_multiple_paths_bottom_sheet_future_paths {
    return Intl.message(
      'Future paths',
      name: 'select_multiple_paths_bottom_sheet_future_paths',
      desc: '',
      args: [],
    );
  }

  /// `Past paths`
  String get select_multiple_paths_bottom_sheet_past_paths {
    return Intl.message(
      'Past paths',
      name: 'select_multiple_paths_bottom_sheet_past_paths',
      desc: '',
      args: [],
    );
  }

  /// `Include more paths`
  String get new_vision_board_form_paths_section_include_more_button {
    return Intl.message(
      'Include more paths',
      name: 'new_vision_board_form_paths_section_include_more_button',
      desc: '',
      args: [],
    );
  }

  /// `Edit paths`
  String get new_vision_board_form_paths_section_edit_button {
    return Intl.message(
      'Edit paths',
      name: 'new_vision_board_form_paths_section_edit_button',
      desc: '',
      args: [],
    );
  }

  /// `Select notes`
  String get select_multiple_notes_bottom_sheet_title {
    return Intl.message(
      'Select notes',
      name: 'select_multiple_notes_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Clear all`
  String get select_multiple_notes_bottom_sheet_clear_all {
    return Intl.message(
      'Clear all',
      name: 'select_multiple_notes_bottom_sheet_clear_all',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get select_multiple_notes_bottom_sheet_confirm {
    return Intl.message(
      'Confirm',
      name: 'select_multiple_notes_bottom_sheet_confirm',
      desc: '',
      args: [],
    );
  }

  /// `You have currently selected:`
  String get select_multiple_notes_bottom_sheet_selected_count_prefix {
    return Intl.message(
      'You have currently selected:',
      name: 'select_multiple_notes_bottom_sheet_selected_count_prefix',
      desc: '',
      args: [],
    );
  }

  /// `{count} {count, plural, one {note} other {notes}}`
  String select_multiple_notes_bottom_sheet_selected_count_suffix(num count) {
    return Intl.message(
      '$count ${Intl.plural(count, one: 'note', other: 'notes')}',
      name: 'select_multiple_notes_bottom_sheet_selected_count_suffix',
      desc: '',
      args: [count],
    );
  }

  /// `Select wisdom stories`
  String get select_multiple_wisdom_stories_bottom_sheet_title {
    return Intl.message(
      'Select wisdom stories',
      name: 'select_multiple_wisdom_stories_bottom_sheet_title',
      desc: '',
      args: [],
    );
  }

  /// `Clear all`
  String get select_multiple_wisdom_stories_bottom_sheet_clear_all {
    return Intl.message(
      'Clear all',
      name: 'select_multiple_wisdom_stories_bottom_sheet_clear_all',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get select_multiple_wisdom_stories_bottom_sheet_confirm {
    return Intl.message(
      'Confirm',
      name: 'select_multiple_wisdom_stories_bottom_sheet_confirm',
      desc: '',
      args: [],
    );
  }

  /// `You have currently selected:`
  String get select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix {
    return Intl.message(
      'You have currently selected:',
      name: 'select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix',
      desc: '',
      args: [],
    );
  }

  /// `{count} {count, plural, one {story} other {stories}}`
  String select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix(
    num count,
  ) {
    return Intl.message(
      '$count ${Intl.plural(count, one: 'story', other: 'stories')}',
      name: 'select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix',
      desc: '',
      args: [count],
    );
  }

  /// `Included notes`
  String get boards_details_page_notes_section_title {
    return Intl.message(
      'Included notes',
      name: 'boards_details_page_notes_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Your paths within this board`
  String get boards_details_page_paths_section_title {
    return Intl.message(
      'Your paths within this board',
      name: 'boards_details_page_paths_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Your saved Wisdom stories`
  String get boards_details_page_wisdom_stories_section_title {
    return Intl.message(
      'Your saved Wisdom stories',
      name: 'boards_details_page_wisdom_stories_section_title',
      desc: '',
      args: [],
    );
  }

  /// `Edit board`
  String get vision_board_details_page_edit_button_label {
    return Intl.message(
      'Edit board',
      name: 'vision_board_details_page_edit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Delete vision board`
  String
  get vision_board_details_page_delete_vision_board_button_semantics_label {
    return Intl.message(
      'Delete vision board',
      name:
          'vision_board_details_page_delete_vision_board_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Remove this board?`
  String get vision_board_details_page_delete_vision_board_dialog_title {
    return Intl.message(
      'Remove this board?',
      name: 'vision_board_details_page_delete_vision_board_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Once removed, it won't appear in your vision boards and you can't undo this.`
  String get vision_board_details_page_delete_vision_board_dialog_message {
    return Intl.message(
      'Once removed, it won\'t appear in your vision boards and you can\'t undo this.',
      name: 'vision_board_details_page_delete_vision_board_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String
  get vision_board_details_page_delete_vision_board_dialog_action_cancel {
    return Intl.message(
      'Cancel',
      name:
          'vision_board_details_page_delete_vision_board_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, remove`
  String
  get vision_board_details_page_delete_vision_board_dialog_action_discard {
    return Intl.message(
      'Yes, remove',
      name:
          'vision_board_details_page_delete_vision_board_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `You removed your board`
  String get vision_board_delete_snackbar_message {
    return Intl.message(
      'You removed your board',
      name: 'vision_board_delete_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Paths successfully modified`
  String get vision_board_paths_modified_snackbar_message {
    return Intl.message(
      'Paths successfully modified',
      name: 'vision_board_paths_modified_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Notes successfully modified`
  String get vision_board_notes_modified_snackbar_message {
    return Intl.message(
      'Notes successfully modified',
      name: 'vision_board_notes_modified_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Wisdom Stories successfully modified`
  String get vision_board_wisdom_stories_modified_snackbar_message {
    return Intl.message(
      'Wisdom Stories successfully modified',
      name: 'vision_board_wisdom_stories_modified_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with deleting your board`
  String get vision_board_delete_error_snackbar_message {
    return Intl.message(
      'There was a problem with deleting your board',
      name: 'vision_board_delete_error_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Board updated successfully`
  String get vision_board_updated_snackbar_message {
    return Intl.message(
      'Board updated successfully',
      name: 'vision_board_updated_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Abort board editing?`
  String get new_vision_board_page_discard_edit_dialog_title {
    return Intl.message(
      'Abort board editing?',
      name: 'new_vision_board_page_discard_edit_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `If you do it now, your edits will be lost and you'll need to start over again. You can keep editing instead.`
  String get new_vision_board_page_discard_edit_dialog_message {
    return Intl.message(
      'If you do it now, your edits will be lost and you\'ll need to start over again. You can keep editing instead.',
      name: 'new_vision_board_page_discard_edit_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Keep editing`
  String get new_vision_board_page_discard_edit_dialog_action_cancel {
    return Intl.message(
      'Keep editing',
      name: 'new_vision_board_page_discard_edit_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, abort`
  String get new_vision_board_page_discard_edit_dialog_action_discard {
    return Intl.message(
      'Yes, abort',
      name: 'new_vision_board_page_discard_edit_dialog_action_discard',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FVisionBoardsStrings> {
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
  Future<FVisionBoardsStrings> load(Locale locale) =>
      FVisionBoardsStrings.load(locale);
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
