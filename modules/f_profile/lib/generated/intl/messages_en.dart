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

  static String m0(version) => "Version ${version}";

  static String m1(maxLength) => "Max. ${maxLength} characters";

  static String m2(maxLength) => "Max. ${maxLength} characters";

  static String m3(name, surname) => "${name} ${surname}";

  static String m4(storeName) =>
      "Couldn\'t open store subscription page. Please head to the ${storeName} to manage your subscription.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_version": m0,
    "belief_system_header_label": MessageLookupByLibrary.simpleMessage(
      "Belief system",
    ),
    "change_compass_personality_page_error":
        MessageLookupByLibrary.simpleMessage(
          "Failed to change Compass personality. Please try again.",
        ),
    "change_compass_personality_page_retry":
        MessageLookupByLibrary.simpleMessage("Try again"),
    "change_compass_personality_page_save_button":
        MessageLookupByLibrary.simpleMessage("Save changes"),
    "change_compass_personality_page_success":
        MessageLookupByLibrary.simpleMessage("You changed Compass personality"),
    "change_compass_personality_page_title":
        MessageLookupByLibrary.simpleMessage("Compass tone"),
    "change_goal_page_error": MessageLookupByLibrary.simpleMessage(
      "Failed to change goal. Please try again.",
    ),
    "change_goal_page_retry": MessageLookupByLibrary.simpleMessage("Try again"),
    "change_goal_page_save_button": MessageLookupByLibrary.simpleMessage(
      "Save changes",
    ),
    "change_goal_page_success": MessageLookupByLibrary.simpleMessage(
      "You changed your goal",
    ),
    "change_goal_page_title": MessageLookupByLibrary.simpleMessage(
      "Change your goal",
    ),
    "country_header_label": MessageLookupByLibrary.simpleMessage("Country"),
    "edit_personal_data_page_about_you_helper": m1,
    "edit_personal_data_page_about_you_hint":
        MessageLookupByLibrary.simpleMessage(
          "This is an example of my description",
        ),
    "edit_personal_data_page_about_you_label":
        MessageLookupByLibrary.simpleMessage("About you (Optional)"),
    "edit_personal_data_page_belief_system_label":
        MessageLookupByLibrary.simpleMessage("Belief system"),
    "edit_personal_data_page_country_label":
        MessageLookupByLibrary.simpleMessage("Country"),
    "edit_personal_data_page_error": MessageLookupByLibrary.simpleMessage(
      "Failed to update personal data. Please try again.",
    ),
    "edit_personal_data_page_retry": MessageLookupByLibrary.simpleMessage(
      "Try again",
    ),
    "edit_personal_data_page_save_button": MessageLookupByLibrary.simpleMessage(
      "Save changes",
    ),
    "edit_personal_data_page_success": MessageLookupByLibrary.simpleMessage(
      "Personal data updated",
    ),
    "edit_personal_data_page_title": MessageLookupByLibrary.simpleMessage(
      "Edit personal data",
    ),
    "edit_personal_data_page_username_helper": m2,
    "edit_personal_data_page_username_label":
        MessageLookupByLibrary.simpleMessage("Username"),
    "invalid_username_message": MessageLookupByLibrary.simpleMessage(
      "Up to 30 characters allowed: English letters, numbers, Thai characters, _ and -; cannot start with _ or -",
    ),
    "logged_out_failure_message": MessageLookupByLibrary.simpleMessage(
      "You have been logged out, but errors occurred",
    ),
    "logged_out_success_message": MessageLookupByLibrary.simpleMessage(
      "You have been successfully logged out",
    ),
    "personal_details_page_button_save": MessageLookupByLibrary.simpleMessage(
      "Save changes",
    ),
    "personal_details_page_description": MessageLookupByLibrary.simpleMessage(
      "Description personal data",
    ),
    "personal_details_page_field_birth_date":
        MessageLookupByLibrary.simpleMessage("Birth date"),
    "personal_details_page_field_name": MessageLookupByLibrary.simpleMessage(
      "Name",
    ),
    "personal_details_page_field_surname": MessageLookupByLibrary.simpleMessage(
      "Surname",
    ),
    "personal_details_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "Personal details saved successfully!",
        ),
    "personal_details_page_title": MessageLookupByLibrary.simpleMessage(
      "Personal data",
    ),
    "profile_page_app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "profile_page_change_goal": MessageLookupByLibrary.simpleMessage(
      "Change your goal",
    ),
    "profile_page_change_password": MessageLookupByLibrary.simpleMessage(
      "Change password",
    ),
    "profile_page_change_password_success":
        MessageLookupByLibrary.simpleMessage("Password changed successfully"),
    "profile_page_compass_tone": MessageLookupByLibrary.simpleMessage(
      "Change AI compass tone",
    ),
    "profile_page_contact": MessageLookupByLibrary.simpleMessage("Contact"),
    "profile_page_delete_account": MessageLookupByLibrary.simpleMessage(
      "Delete account",
    ),
    "profile_page_formated_username": m3,
    "profile_page_google_play": MessageLookupByLibrary.simpleMessage(
      "Google Play",
    ),
    "profile_page_licenses": MessageLookupByLibrary.simpleMessage("Licenses"),
    "profile_page_logout": MessageLookupByLibrary.simpleMessage("Log out"),
    "profile_page_logout_confirmation_cancel":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "profile_page_logout_confirmation_confirm":
        MessageLookupByLibrary.simpleMessage("Log out"),
    "profile_page_logout_confirmation_message":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to log out?",
        ),
    "profile_page_logout_confirmation_title":
        MessageLookupByLibrary.simpleMessage("Log out"),
    "profile_page_notifications": MessageLookupByLibrary.simpleMessage(
      "Notifications",
    ),
    "profile_page_open_store_error": m4,
    "profile_page_personal_data": MessageLookupByLibrary.simpleMessage(
      "Personal data",
    ),
    "profile_page_premium": MessageLookupByLibrary.simpleMessage(
      "Get premium guidance",
    ),
    "profile_page_premium_button_label": MessageLookupByLibrary.simpleMessage(
      "Get premium guidance",
    ),
    "profile_page_premium_manage_button_label":
        MessageLookupByLibrary.simpleMessage("Manage premium"),
    "profile_page_privacy_policy": MessageLookupByLibrary.simpleMessage(
      "Privacy policy",
    ),
    "profile_page_terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "Terms and conditions",
    ),
    "profile_page_theme_switcher_title": MessageLookupByLibrary.simpleMessage(
      "Dark mode",
    ),
    "profile_page_title": MessageLookupByLibrary.simpleMessage("Settings"),
  };
}
