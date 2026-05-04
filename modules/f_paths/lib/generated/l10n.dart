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

class FPathsStrings {
  FPathsStrings();

  static FPathsStrings? _current;

  static FPathsStrings get current {
    assert(
      _current != null,
      'No instance of FPathsStrings was loaded. Try to initialize the FPathsStrings delegate before accessing FPathsStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FPathsStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FPathsStrings();
      FPathsStrings._current = instance;

      return instance;
    });
  }

  static FPathsStrings of(BuildContext context) {
    final instance = FPathsStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FPathsStrings present in the widget tree. Did you add FPathsStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FPathsStrings? maybeOf(BuildContext context) {
    return Localizations.of<FPathsStrings>(context, FPathsStrings);
  }

  /// `Add new action`
  String get paths_tab_add_path_button_label {
    return Intl.message(
      'Add new action',
      name: 'paths_tab_add_path_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Add action`
  String get new_path_page_title {
    return Intl.message(
      'Add action',
      name: 'new_path_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get new_path_page_trailing_icon_semantics_label {
    return Intl.message(
      'Close',
      name: 'new_path_page_trailing_icon_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Title`
  String get new_path_form_title_field_label {
    return Intl.message(
      'Title',
      name: 'new_path_form_title_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your action’s title`
  String get new_path_form_title_field_hint {
    return Intl.message(
      'Enter your action’s title',
      name: 'new_path_form_title_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, one{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_path_form_title_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_path_form_title_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Description (optional)`
  String get new_path_form_description_field_label {
    return Intl.message(
      'Description (optional)',
      name: 'new_path_form_description_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter some info about your new action`
  String get new_path_form_description_field_hint {
    return Intl.message(
      'Enter some info about your new action',
      name: 'new_path_form_description_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `{maxLength, plural, =1{Max. {maxLength} character} other{Max. {maxLength} characters}}`
  String new_path_form_description_field_helper(num maxLength) {
    return Intl.plural(
      maxLength,
      one: 'Max. $maxLength character',
      other: 'Max. $maxLength characters',
      name: 'new_path_form_description_field_helper',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Completion date`
  String get new_path_form_date_field_label {
    return Intl.message(
      'Completion date',
      name: 'new_path_form_date_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Select the date of your action`
  String get new_path_form_date_field_hint {
    return Intl.message(
      'Select the date of your action',
      name: 'new_path_form_date_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save new action`
  String get new_path_form_submit_button_label {
    return Intl.message(
      'Save new action',
      name: 'new_path_form_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with adding your action`
  String get new_path_page_failure_snackbar_message {
    return Intl.message(
      'There was a problem with adding your action',
      name: 'new_path_page_failure_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Discard this action?`
  String get new_path_page_discard_changes_dialog_title {
    return Intl.message(
      'Discard this action?',
      name: 'new_path_page_discard_changes_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `If you do it now, your input will be lost. You can keep editing instead.`
  String get new_path_page_discard_changes_dialog_message {
    return Intl.message(
      'If you do it now, your input will be lost. You can keep editing instead.',
      name: 'new_path_page_discard_changes_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Keep adding`
  String get new_path_page_discard_changes_dialog_action_cancel {
    return Intl.message(
      'Keep adding',
      name: 'new_path_page_discard_changes_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, discard`
  String get new_path_page_discard_changes_dialog_action_discard {
    return Intl.message(
      'Yes, discard',
      name: 'new_path_page_discard_changes_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `Leave without saving?`
  String get new_path_page_discard_edit_dialog_title {
    return Intl.message(
      'Leave without saving?',
      name: 'new_path_page_discard_edit_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `If you do it, your edits will be lost. You can keep editing instead.`
  String get new_path_page_discard_edit_dialog_message {
    return Intl.message(
      'If you do it, your edits will be lost. You can keep editing instead.',
      name: 'new_path_page_discard_edit_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Keep editing`
  String get new_path_page_discard_edit_dialog_action_cancel {
    return Intl.message(
      'Keep editing',
      name: 'new_path_page_discard_edit_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Yes, discard`
  String get new_path_page_discard_edit_dialog_action_discard {
    return Intl.message(
      'Yes, discard',
      name: 'new_path_page_discard_edit_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `Update action`
  String get new_path_page_edit_button_label {
    return Intl.message(
      'Update action',
      name: 'new_path_page_edit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `No actions yet`
  String get paths_tab_empty_state_title {
    return Intl.message(
      'No actions yet',
      name: 'paths_tab_empty_state_title',
      desc: '',
      args: [],
    );
  }

  /// `Walking, breathing, meditating or a 5-minuter skill practice? Each can be a small step. Add it here to keep your rhythm.`
  String get paths_tab_empty_state_description {
    return Intl.message(
      'Walking, breathing, meditating or a 5-minuter skill practice? Each can be a small step. Add it here to keep your rhythm.',
      name: 'paths_tab_empty_state_description',
      desc: '',
      args: [],
    );
  }

  /// `Your recent actions`
  String get paths_tab_title {
    return Intl.message(
      'Your recent actions',
      name: 'paths_tab_title',
      desc: '',
      args: [],
    );
  }

  /// `You have completed your action`
  String get paths_tab_status_update_success_message {
    return Intl.message(
      'You have completed your action',
      name: 'paths_tab_status_update_success_message',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with updating your action`
  String get paths_tab_status_update_failure_message {
    return Intl.message(
      'There was a problem with updating your action',
      name: 'paths_tab_status_update_failure_message',
      desc: '',
      args: [],
    );
  }

  /// `You have restored your action`
  String get paths_tab_status_update_restore_success_message {
    return Intl.message(
      'You have restored your action',
      name: 'paths_tab_status_update_restore_success_message',
      desc: '',
      args: [],
    );
  }

  /// `Edit path`
  String get edit_path_page_title {
    return Intl.message(
      'Edit path',
      name: 'edit_path_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Path added successfully`
  String get path_added_snackbar_message {
    return Intl.message(
      'Path added successfully',
      name: 'path_added_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Path deleted successfully`
  String get path_delete_snackbar_message {
    return Intl.message(
      'Path deleted successfully',
      name: 'path_delete_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get path_details_page_complete_path_button_label {
    return Intl.message(
      'Complete',
      name: 'path_details_page_complete_path_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get path_details_page_delete_path_button_semantics_label {
    return Intl.message(
      'Delete',
      name: 'path_details_page_delete_path_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get path_details_page_delete_path_dialog_action_cancel {
    return Intl.message(
      'Cancel',
      name: 'path_details_page_delete_path_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get path_details_page_delete_path_dialog_action_discard {
    return Intl.message(
      'Confirm',
      name: 'path_details_page_delete_path_dialog_action_discard',
      desc: '',
      args: [],
    );
  }

  /// `Once removed, it won't appear in your journal and you can't undo this.`
  String get path_details_page_delete_path_dialog_message {
    return Intl.message(
      'Once removed, it won\'t appear in your journal and you can\'t undo this.',
      name: 'path_details_page_delete_path_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `Remove this path?`
  String get path_details_page_delete_path_dialog_title {
    return Intl.message(
      'Remove this path?',
      name: 'path_details_page_delete_path_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get path_details_page_edit_path_button_label {
    return Intl.message(
      'Edit',
      name: 'path_details_page_edit_path_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get path_details_page_restore_path_button_label {
    return Intl.message(
      'Restore',
      name: 'path_details_page_restore_path_button_label',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with your path`
  String get path_error_snackbar_message {
    return Intl.message(
      'There was a problem with your path',
      name: 'path_error_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Path updated successfully`
  String get path_updated_snackbar_message {
    return Intl.message(
      'Path updated successfully',
      name: 'path_updated_snackbar_message',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FPathsStrings> {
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
  Future<FPathsStrings> load(Locale locale) => FPathsStrings.load(locale);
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
