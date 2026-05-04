// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(maxLength) =>
      "${Intl.plural(maxLength, one: 'Max. ${maxLength} character', other: 'Max. ${maxLength} characters')}";

  static String m1(maxLength) =>
      "${Intl.plural(maxLength, one: 'Max. ${maxLength} character', other: 'Max. ${maxLength} characters')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "new_note_form_description_field_helper": m0,
    "new_note_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "Enter some info about your new note",
        ),
    "new_note_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Description (optional)"),
    "new_note_form_mood_field_hint": MessageLookupByLibrary.simpleMessage(
      "Select your today’s mood",
    ),
    "new_note_form_mood_field_label": MessageLookupByLibrary.simpleMessage(
      "Mood",
    ),
    "new_note_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Save new note",
    ),
    "new_note_form_title_field_helper": m1,
    "new_note_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your note’s title",
    ),
    "new_note_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "Title",
    ),
    "new_note_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep adding"),
    "new_note_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, discard"),
    "new_note_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it now, your input will be lost. You can keep editing instead.",
        ),
    "new_note_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Discard this note?"),
    "new_note_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep editing"),
    "new_note_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, leave"),
    "new_note_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it, your edits will be lost. You can keep editing instead.",
        ),
    "new_note_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("Leave without saving?"),
    "new_note_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "Update note",
    ),
    "new_note_page_edit_title": MessageLookupByLibrary.simpleMessage(
      "Edit note",
    ),
    "new_note_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "There was a problem with adding your note",
        ),
    "new_note_page_title": MessageLookupByLibrary.simpleMessage("Add note"),
    "new_note_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Close"),
    "note_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Note added successfully",
    ),
    "note_delete_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "There was a problem with deleting your note",
    ),
    "note_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Note deleted successfully",
    ),
    "note_details_page_delete_note_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Delete note"),
    "note_details_page_delete_note_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "note_details_page_delete_note_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, remove"),
    "note_details_page_delete_note_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Once removed, it won\'t appear in your journal and you can\'t undo this.",
        ),
    "note_details_page_delete_note_dialog_title":
        MessageLookupByLibrary.simpleMessage("Remove this note?"),
    "note_details_page_edit_note_button_label":
        MessageLookupByLibrary.simpleMessage("Edit note"),
    "note_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Note updated successfully",
    ),
    "notes_tab_add_new_note_button_label": MessageLookupByLibrary.simpleMessage(
      "Add new note",
    ),
    "notes_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Share what matters to you right now.  We’ll keep it in your journal and revisit together anytime.",
    ),
    "notes_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "No notes yet",
    ),
    "notes_tab_title": MessageLookupByLibrary.simpleMessage(
      "Your recent notes",
    ),
  };
}
