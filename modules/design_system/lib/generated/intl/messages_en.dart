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
      "${itemsCount} ${Intl.plural(itemsCount, one: 'result', other: 'results')} displayed";

  static String m1(currentStep, totalSteps) =>
      "Step ${currentStep}/${totalSteps}";

  static String m2(url) =>
      "Unable to open the external browser for the specified URL:\n${url}\nWebsite address is copied to the clipboard. Please open it manually.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Sign in with Apple"),
    "belief_system_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "Confirm",
    ),
    "belief_system_modal_title": MessageLookupByLibrary.simpleMessage(
      "Select belief system",
    ),
    "belief_system_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "Belief system selected",
    ),
    "country_code_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "Confirm",
    ),
    "country_code_modal_no_results_subtitle": MessageLookupByLibrary.simpleMessage(
      "Check your typed name of the country or try to search for a different one",
    ),
    "country_code_modal_no_results_title": MessageLookupByLibrary.simpleMessage(
      "No results found",
    ),
    "country_code_modal_search_hint": MessageLookupByLibrary.simpleMessage(
      "Find your country",
    ),
    "country_code_modal_title": MessageLookupByLibrary.simpleMessage(
      "Select country",
    ),
    "country_code_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "Country selected",
    ),
    "date_picker_button_label": MessageLookupByLibrary.simpleMessage(
      "Confirm date",
    ),
    "date_picker_title": MessageLookupByLibrary.simpleMessage("Select date"),
    "dor_error_box_message": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "dor_error_box_retry_button_label": MessageLookupByLibrary.simpleMessage(
      "Try again",
    ),
    "dor_loading_box_accessibility_label": MessageLookupByLibrary.simpleMessage(
      "Loading animation",
    ),
    "dor_paginated_page_items_counter": m0,
    "dor_step_indicator_subpage_back": MessageLookupByLibrary.simpleMessage(
      "Back",
    ),
    "dor_step_indicator_subpage_complete": MessageLookupByLibrary.simpleMessage(
      "Complete",
    ),
    "dor_step_indicator_subpage_continue": MessageLookupByLibrary.simpleMessage(
      "Continue",
    ),
    "dor_step_indicator_subpage_finish": MessageLookupByLibrary.simpleMessage(
      "Finish",
    ),
    "dor_step_indicator_subpage_next": MessageLookupByLibrary.simpleMessage(
      "Next",
    ),
    "dor_step_indicator_subpage_step_count": m1,
    "dor_top_app_bar_close_icon_label": MessageLookupByLibrary.simpleMessage(
      "Close",
    ),
    "dor_top_app_bar_navigate_before_label":
        MessageLookupByLibrary.simpleMessage("Navigate back"),
    "generic_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "generic_language_name_english": MessageLookupByLibrary.simpleMessage(
      "English",
    ),
    "generic_language_name_indonesian": MessageLookupByLibrary.simpleMessage(
      "Indonesian",
    ),
    "generic_language_name_thai": MessageLookupByLibrary.simpleMessage("Thai"),
    "go_premium_banner_title": MessageLookupByLibrary.simpleMessage(
      "You’ve reached the daily limit of your free plan.",
    ),
    "go_premium_banner_title_bold": MessageLookupByLibrary.simpleMessage(
      " Go Premium",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Sign in with Google"),
    "mood_bottom_sheet_button_label": MessageLookupByLibrary.simpleMessage(
      "Confirm mood",
    ),
    "mood_bottom_sheet_title": MessageLookupByLibrary.simpleMessage(
      "Select mood",
    ),
    "note_list_tile_title": MessageLookupByLibrary.simpleMessage(
      "Selected mood:",
    ),
    "password_validation_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage("At least one lowercase letter."),
    "password_validation_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("At least one number."),
    "password_validation_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage("At least one special character."),
    "password_validation_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage("At least one uppercase letter."),
    "password_validation_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("Minimum 8 characters."),
    "path_action_complete_label": MessageLookupByLibrary.simpleMessage(
      "Complete",
    ),
    "path_action_restore_label": MessageLookupByLibrary.simpleMessage(
      "Restore",
    ),
    "path_details_page_awaiting_path_status_label":
        MessageLookupByLibrary.simpleMessage("Awaiting"),
    "path_details_page_completed_path_status_label":
        MessageLookupByLibrary.simpleMessage("Completed"),
    "path_details_page_overdue_path_status_label":
        MessageLookupByLibrary.simpleMessage("Overdue"),
    "path_item_tap_hint": MessageLookupByLibrary.simpleMessage(
      "Show path details",
    ),
    "time_to_read_10_minutes": MessageLookupByLibrary.simpleMessage(
      "10 minutes",
    ),
    "time_to_read_20_minutes": MessageLookupByLibrary.simpleMessage(
      "20 minutes",
    ),
    "time_to_read_5_minutes": MessageLookupByLibrary.simpleMessage("5 minutes"),
    "time_to_read_over_20_minutes": MessageLookupByLibrary.simpleMessage(
      "Over 20 minutes",
    ),
    "webview_page_error_message": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "webview_page_failed_to_load_website_message": m2,
    "webview_page_no_internet_connection_message":
        MessageLookupByLibrary.simpleMessage("No internet connection"),
    "webview_page_webview_unavailable_message":
        MessageLookupByLibrary.simpleMessage(
          "Content can’t be displayed in the app. Redirecting to the external browser.",
        ),
  };
}
