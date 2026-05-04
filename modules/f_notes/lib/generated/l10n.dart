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

class FNotesStrings {
  FNotesStrings();

  static FNotesStrings? _current;

  static FNotesStrings get current {
    assert(
      _current != null,
      'No instance of FNotesStrings was loaded. Try to initialize the FNotesStrings delegate before accessing FNotesStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FNotesStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FNotesStrings();
      FNotesStrings._current = instance;

      return instance;
    });
  }

  static FNotesStrings of(BuildContext context) {
    final instance = FNotesStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FNotesStrings present in the widget tree. Did you add FNotesStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FNotesStrings? maybeOf(BuildContext context) {
    return Localizations.of<FNotesStrings>(context, FNotesStrings);
  }

  /// `Add note`
  String get new_note_page_title {
    return Intl.message(
      'Add note',
      name: 'new_note_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get new_note_page_trailing_icon_semantics_label {
    return Intl.message(
      'Close',
      name: 'new_note_page_trailing_icon_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get new_note_form_title_field_label {
    return Intl.message(
      'Title',
      name: 'new_note_form_title_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your note’s title`
  String get new_note_form_title_field_hint {
    return Intl.message(
      'Enter your note’s title',
      name: 'new_note_form_title_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, one{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_note_form_title_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_note_form_title_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Description (optional)`
  String get new_note_form_description_field_label {
    return Intl.message(
      'Description (optional)',
      name: 'new_note_form_description_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter some info about your new note`
  String get new_note_form_description_field_hint {
    return Intl.message(
      'Enter some info about your new note',
      name: 'new_note_form_description_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, =1{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_note_form_description_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_note_form_description_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Mood`
  String get new_note_form_mood_field_label {
    return Intl.message(
      'Mood',
      name: 'new_note_form_mood_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Select your today’s mood`
  String get new_note_form_mood_field_hint {
    return Intl.message(
      'Select your today’s mood',
      name: 'new_note_form_mood_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save new note`
  String get new_note_form_submit_button_label {
    return Intl.message(
      'Save new note',
      name: 'new_note_form_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with adding your note`
  String get new_note_page_failure_snackbar_message {
    return Intl.message(
      'There was a problem with adding your note',
      name: 'new_note_page_failure_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Discard this note?`
  String get new_note_page_discard_changes_dialog_title {
    return Intl.message(
      'Discard this note?',
      name: 'new_note_page_discard_changes_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `If you do it now, your input will be lost. You can keep editing instead.`
  String get new_note_page_discard_changes_dialog_message {
    return Intl.message(
      'If you do it now, your input will be lost. You can keep editing instead.',
      name: 'new_note_page_discard_changes_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Keep adding`
  String get new_note_page_discard_changes_dialog_action_cancel {
    return Intl.message(
      'Keep adding',
      name: 'new_note_page_discard_changes_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, discard`
  String get new_note_page_discard_changes_dialog_action_discard {
    return Intl.message(
      'Yes, discard',
      name: 'new_note_page_discard_changes_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `No notes yet`
  String get notes_tab_empty_state_title {
    return Intl.message(
      'No notes yet',
      name: 'notes_tab_empty_state_title',
      desc: '',
      args: [],
    );
  }

  /// `Share what matters to you right now.  We’ll keep it in your journal and revisit together anytime.`
  String get notes_tab_empty_state_description {
    return Intl.message(
      'Share what matters to you right now.  We’ll keep it in your journal and revisit together anytime.',
      name: 'notes_tab_empty_state_description',
      desc: '',
      args: [],
    );
  }

  /// `Add new note`
  String get notes_tab_add_new_note_button_label {
    return Intl.message(
      'Add new note',
      name: 'notes_tab_add_new_note_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Your recent notes`
  String get notes_tab_title {
    return Intl.message(
      'Your recent notes',
      name: 'notes_tab_title',
      desc: '',
      args: [],
    );
  }

  /// `Edit note`
  String get note_details_page_edit_note_button_label {
    return Intl.message(
      'Edit note',
      name: 'note_details_page_edit_note_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Delete note`
  String get note_details_page_delete_note_button_semantics_label {
    return Intl.message(
      'Delete note',
      name: 'note_details_page_delete_note_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Keep editing`
  String get new_note_page_discard_edit_dialog_action_cancel {
    return Intl.message(
      'Keep editing',
      name: 'new_note_page_discard_edit_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, leave`
  String get new_note_page_discard_edit_dialog_action_discard {
    return Intl.message(
      'Yes, leave',
      name: 'new_note_page_discard_edit_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `If you do it, your edits will be lost. You can keep editing instead.`
  String get new_note_page_discard_edit_dialog_message {
    return Intl.message(
      'If you do it, your edits will be lost. You can keep editing instead.',
      name: 'new_note_page_discard_edit_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Leave without saving?`
  String get new_note_page_discard_edit_dialog_title {
    return Intl.message(
      'Leave without saving?',
      name: 'new_note_page_discard_edit_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Update note`
  String get new_note_page_edit_button_label {
    return Intl.message(
      'Update note',
      name: 'new_note_page_edit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Edit note`
  String get new_note_page_edit_title {
    return Intl.message(
      'Edit note',
      name: 'new_note_page_edit_title',
      desc: '',
      args: [],
    );
  }

  /// `Note added successfully`
  String get note_added_snackbar_message {
    return Intl.message(
      'Note added successfully',
      name: 'note_added_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Note deleted successfully`
  String get note_delete_snackbar_message {
    return Intl.message(
      'Note deleted successfully',
      name: 'note_delete_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get note_details_page_delete_note_dialog_action_cancel {
    return Intl.message(
      'Cancel',
      name: 'note_details_page_delete_note_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, remove`
  String get note_details_page_delete_note_dialog_action_discard {
    return Intl.message(
      'Yes, remove',
      name: 'note_details_page_delete_note_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `Once removed, it won't appear in your journal and you can't undo this.`
  String get note_details_page_delete_note_dialog_message {
    return Intl.message(
      'Once removed, it won\'t appear in your journal and you can\'t undo this.',
      name: 'note_details_page_delete_note_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Remove this note?`
  String get note_details_page_delete_note_dialog_title {
    return Intl.message(
      'Remove this note?',
      name: 'note_details_page_delete_note_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Note updated successfully`
  String get note_updated_snackbar_message {
    return Intl.message(
      'Note updated successfully',
      name: 'note_updated_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with deleting your note`
  String get note_delete_error_snackbar_message {
    return Intl.message(
      'There was a problem with deleting your note',
      name: 'note_delete_error_snackbar_message',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FNotesStrings> {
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
  Future<FNotesStrings> load(Locale locale) => FNotesStrings.load(locale);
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
