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
    "edit_path_page_title": MessageLookupByLibrary.simpleMessage("Edit path"),
    "new_path_form_date_field_hint": MessageLookupByLibrary.simpleMessage(
      "Select the date of your action",
    ),
    "new_path_form_date_field_label": MessageLookupByLibrary.simpleMessage(
      "Completion date",
    ),
    "new_path_form_description_field_helper": m0,
    "new_path_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "Enter some info about your new action",
        ),
    "new_path_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Description (optional)"),
    "new_path_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Save new action",
    ),
    "new_path_form_title_field_helper": m1,
    "new_path_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your action’s title",
    ),
    "new_path_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "Title",
    ),
    "new_path_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep adding"),
    "new_path_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, discard"),
    "new_path_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it now, your input will be lost. You can keep editing instead.",
        ),
    "new_path_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Discard this action?"),
    "new_path_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep editing"),
    "new_path_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, discard"),
    "new_path_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it, your edits will be lost. You can keep editing instead.",
        ),
    "new_path_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("Leave without saving?"),
    "new_path_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "Update action",
    ),
    "new_path_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "There was a problem with adding your action",
        ),
    "new_path_page_title": MessageLookupByLibrary.simpleMessage("Add action"),
    "new_path_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Close"),
    "path_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Path added successfully",
    ),
    "path_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Path deleted successfully",
    ),
    "path_details_page_complete_path_button_label":
        MessageLookupByLibrary.simpleMessage("Complete"),
    "path_details_page_delete_path_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Delete"),
    "path_details_page_delete_path_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "path_details_page_delete_path_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "path_details_page_delete_path_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Once removed, it won\'t appear in your journal and you can\'t undo this.",
        ),
    "path_details_page_delete_path_dialog_title":
        MessageLookupByLibrary.simpleMessage("Remove this path?"),
    "path_details_page_edit_path_button_label":
        MessageLookupByLibrary.simpleMessage("Edit"),
    "path_details_page_restore_path_button_label":
        MessageLookupByLibrary.simpleMessage("Restore"),
    "path_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "There was a problem with your path",
    ),
    "path_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Path updated successfully",
    ),
    "paths_tab_add_path_button_label": MessageLookupByLibrary.simpleMessage(
      "Add new action",
    ),
    "paths_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Walking, breathing, meditating or a 5-minuter skill practice? Each can be a small step. Add it here to keep your rhythm.",
    ),
    "paths_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "No actions yet",
    ),
    "paths_tab_status_update_failure_message":
        MessageLookupByLibrary.simpleMessage(
          "There was a problem with updating your action",
        ),
    "paths_tab_status_update_restore_success_message":
        MessageLookupByLibrary.simpleMessage("You have restored your action"),
    "paths_tab_status_update_success_message":
        MessageLookupByLibrary.simpleMessage("You have completed your action"),
    "paths_tab_title": MessageLookupByLibrary.simpleMessage(
      "Your recent actions",
    ),
  };
}
