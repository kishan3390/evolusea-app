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

  static String m0(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'item', other: 'items')}";

  static String m1(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'Board', other: 'Boards')} created";

  static String m2(maxLength) =>
      "${Intl.plural(maxLength, one: 'Max. ${maxLength} character', other: 'Max. ${maxLength} characters')}";

  static String m3(maxLength) =>
      "${Intl.plural(maxLength, one: 'Max. ${maxLength} character', other: 'Max. ${maxLength} characters')}";

  static String m4(count) =>
      "${count} ${Intl.plural(count, one: 'note', other: 'notes')}";

  static String m5(count) =>
      "${count} ${Intl.plural(count, one: 'path', other: 'paths')}";

  static String m6(count) =>
      "${count} ${Intl.plural(count, one: 'story', other: 'stories')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "boards_details_page_notes_section_title":
        MessageLookupByLibrary.simpleMessage("Included notes"),
    "boards_details_page_paths_section_title":
        MessageLookupByLibrary.simpleMessage("Your paths within this board"),
    "boards_details_page_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage("Your saved Wisdom stories"),
    "boards_page_create_new_board_button_label":
        MessageLookupByLibrary.simpleMessage("Create a new board"),
    "boards_page_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Create a new vision board and build your unique story over time.",
    ),
    "boards_page_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "No boards yet",
    ),
    "boards_page_list_item_items_count": m0,
    "boards_page_subtitle": m1,
    "boards_page_title": MessageLookupByLibrary.simpleMessage("Vision Boards"),
    "edit_vision_board_form_submit_button_label":
        MessageLookupByLibrary.simpleMessage("Save changes"),
    "edit_vision_board_page_title": MessageLookupByLibrary.simpleMessage(
      "Edit board",
    ),
    "new_vision_board_form_description_field_helper": m2,
    "new_vision_board_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage("Describe your board"),
    "new_vision_board_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Description (optional)"),
    "new_vision_board_form_notes_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit notes"),
    "new_vision_board_form_notes_section_button_label":
        MessageLookupByLibrary.simpleMessage("Select notes"),
    "new_vision_board_form_notes_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Place what’s been on your mind lately onto your board to give your space more meaning.",
        ),
    "new_vision_board_form_notes_section_edit_button":
        MessageLookupByLibrary.simpleMessage("Edit notes"),
    "new_vision_board_form_notes_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Include more notes"),
    "new_vision_board_form_notes_section_title":
        MessageLookupByLibrary.simpleMessage("Notes"),
    "new_vision_board_form_paths_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit paths"),
    "new_vision_board_form_paths_section_button_label":
        MessageLookupByLibrary.simpleMessage("Select paths"),
    "new_vision_board_form_paths_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Choose a Path that resonates with you and let it become part of your board’s journey.",
        ),
    "new_vision_board_form_paths_section_edit_button":
        MessageLookupByLibrary.simpleMessage("Edit paths"),
    "new_vision_board_form_paths_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Include more paths"),
    "new_vision_board_form_paths_section_title":
        MessageLookupByLibrary.simpleMessage("Paths"),
    "new_vision_board_form_submit_button_label":
        MessageLookupByLibrary.simpleMessage("Save new board"),
    "new_vision_board_form_title_field_helper": m3,
    "new_vision_board_form_title_field_hint":
        MessageLookupByLibrary.simpleMessage("Enter your board\'s title"),
    "new_vision_board_form_title_field_label":
        MessageLookupByLibrary.simpleMessage("Title"),
    "new_vision_board_form_wisdom_stories_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit stories"),
    "new_vision_board_form_wisdom_stories_section_button_label":
        MessageLookupByLibrary.simpleMessage("Select stories"),
    "new_vision_board_form_wisdom_stories_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Place what’s been on your mind lately onto your board to give your space more meaning.",
        ),
    "new_vision_board_form_wisdom_stories_section_edit_button":
        MessageLookupByLibrary.simpleMessage("Edit stories"),
    "new_vision_board_form_wisdom_stories_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Include more stories"),
    "new_vision_board_form_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage("Wisdom stories"),
    "new_vision_board_page_about_section_title":
        MessageLookupByLibrary.simpleMessage("About"),
    "new_vision_board_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep adding"),
    "new_vision_board_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, discard"),
    "new_vision_board_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it now, your input will be lost. You can keep editing instead.",
        ),
    "new_vision_board_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Discard this board?"),
    "new_vision_board_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Keep editing"),
    "new_vision_board_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, abort"),
    "new_vision_board_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "If you do it now, your edits will be lost and you\'ll need to start over again. You can keep editing instead.",
        ),
    "new_vision_board_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("Abort board editing?"),
    "new_vision_board_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "There was a problem with adding your board",
        ),
    "new_vision_board_page_title": MessageLookupByLibrary.simpleMessage(
      "New board",
    ),
    "new_vision_board_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Close"),
    "select_multiple_notes_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Clear all"),
    "select_multiple_notes_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "select_multiple_notes_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("You have currently selected:"),
    "select_multiple_notes_bottom_sheet_selected_count_suffix": m4,
    "select_multiple_notes_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Select notes"),
    "select_multiple_paths_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Clear all"),
    "select_multiple_paths_bottom_sheet_close":
        MessageLookupByLibrary.simpleMessage("Close"),
    "select_multiple_paths_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "select_multiple_paths_bottom_sheet_future_paths":
        MessageLookupByLibrary.simpleMessage("Future paths"),
    "select_multiple_paths_bottom_sheet_past_paths":
        MessageLookupByLibrary.simpleMessage("Past paths"),
    "select_multiple_paths_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("You have currently selected:"),
    "select_multiple_paths_bottom_sheet_selected_count_suffix": m5,
    "select_multiple_paths_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Select paths"),
    "select_multiple_paths_bottom_sheet_today_paths":
        MessageLookupByLibrary.simpleMessage("Today\'s paths"),
    "select_multiple_wisdom_stories_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Clear all"),
    "select_multiple_wisdom_stories_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Confirm"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("You have currently selected:"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix": m6,
    "select_multiple_wisdom_stories_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Select wisdom stories"),
    "vision_board_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Board added successfully",
    ),
    "vision_board_delete_error_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "There was a problem with deleting your board",
        ),
    "vision_board_delete_snackbar_message":
        MessageLookupByLibrary.simpleMessage("You removed your board"),
    "vision_board_details_page_delete_vision_board_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Delete vision board"),
    "vision_board_details_page_delete_vision_board_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "vision_board_details_page_delete_vision_board_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Yes, remove"),
    "vision_board_details_page_delete_vision_board_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Once removed, it won\'t appear in your vision boards and you can\'t undo this.",
        ),
    "vision_board_details_page_delete_vision_board_dialog_title":
        MessageLookupByLibrary.simpleMessage("Remove this board?"),
    "vision_board_details_page_edit_button_label":
        MessageLookupByLibrary.simpleMessage("Edit board"),
    "vision_board_notes_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Notes successfully modified"),
    "vision_board_paths_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Paths successfully modified"),
    "vision_board_updated_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Board updated successfully"),
    "vision_board_wisdom_stories_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Wisdom Stories successfully modified",
        ),
  };
}
