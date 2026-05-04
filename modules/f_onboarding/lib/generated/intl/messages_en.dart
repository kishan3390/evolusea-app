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
    "onboarding_page_back_button": MessageLookupByLibrary.simpleMessage("Back"),
    "onboarding_page_compass_personality_subtitle":
        MessageLookupByLibrary.simpleMessage(
          "Pick how you’d like your Compass to guide you",
        ),
    "onboarding_page_compass_personality_title":
        MessageLookupByLibrary.simpleMessage("Compass Tone"),
    "onboarding_page_fifth_step_description1": MessageLookupByLibrary.simpleMessage(
      "We understand that trust is the foundation of using our product. That’s why we make it clear what information is collected, how it is used, and who can see it.",
    ),
    "onboarding_page_fifth_step_description2": MessageLookupByLibrary.simpleMessage(
      "All your data is protected with the highest privacy and security standards, so you can feel confident and safe while using the app.",
    ),
    "onboarding_page_fifth_step_title": MessageLookupByLibrary.simpleMessage(
      "Your Safety and Privacy Are Always Protected",
    ),
    "onboarding_page_goal_subtitle": MessageLookupByLibrary.simpleMessage(
      "What’s one part of yourself you want to care for today?",
    ),
    "onboarding_page_goal_title": MessageLookupByLibrary.simpleMessage(
      "Your goal",
    ),
    "onboarding_page_profile_about_you_helper": m0,
    "onboarding_page_profile_about_you_hint": MessageLookupByLibrary.simpleMessage(
      "Share only what feels comfortable - this helps tailor your next small step.",
    ),
    "onboarding_page_profile_about_you_label":
        MessageLookupByLibrary.simpleMessage(
          "What brought you here today? (optional)",
        ),
    "onboarding_page_profile_belief_system_helper":
        MessageLookupByLibrary.simpleMessage(
          "We will need this detail to provide you information about events in the calendar related to it",
        ),
    "onboarding_page_profile_belief_system_hint":
        MessageLookupByLibrary.simpleMessage("Select your belief system"),
    "onboarding_page_profile_belief_system_label":
        MessageLookupByLibrary.simpleMessage("Belief system"),
    "onboarding_page_profile_button": MessageLookupByLibrary.simpleMessage(
      "Continue",
    ),
    "onboarding_page_profile_country_hint":
        MessageLookupByLibrary.simpleMessage("Select your country"),
    "onboarding_page_profile_country_label":
        MessageLookupByLibrary.simpleMessage("Country"),
    "onboarding_page_profile_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "Profile setup completed successfully!",
        ),
    "onboarding_page_profile_title": MessageLookupByLibrary.simpleMessage(
      "Profile setup",
    ),
    "onboarding_page_profile_username_helper": m1,
    "onboarding_page_profile_username_hint":
        MessageLookupByLibrary.simpleMessage("Enter your username"),
    "onboarding_page_profile_username_label":
        MessageLookupByLibrary.simpleMessage("Username"),
    "onboarding_page_sixth_step_description1": MessageLookupByLibrary.simpleMessage(
      "From now on, you carry a gentle guide - a reminder that clarity, balance, and calm are always within reach.",
    ),
    "onboarding_page_sixth_step_description2": MessageLookupByLibrary.simpleMessage(
      "Take a breath, feel the tide settle, and know this space is here for you. No pressure, just possibilities.",
    ),
    "onboarding_page_sixth_step_description3": MessageLookupByLibrary.simpleMessage(
      "Whether you come back for a quick pause or a deeper reflection, Evolusea will meet you at your own rhythm.",
    ),
    "onboarding_page_sixth_step_description4": MessageLookupByLibrary.simpleMessage(
      "And don’t worry, you can always edit your details anytime in your profile.",
    ),
    "onboarding_page_sixth_step_title": MessageLookupByLibrary.simpleMessage(
      "You are all set to start",
    ),
    "onboarding_page_third_step_description1":
        MessageLookupByLibrary.simpleMessage(
          "Your calm guide in the app  to help you find direction",
        ),
    "onboarding_page_third_step_description2": MessageLookupByLibrary.simpleMessage(
      "Whether you’re seeking inspiration through a Daily Quote, pausing for reflection with your Journal entries or looking for support by asking open questions - AI Compass is here for you.",
    ),
    "onboarding_page_third_step_description3": MessageLookupByLibrary.simpleMessage(
      "We pair simple tools with mindful guidance so you can grow at your own pace and rhythm.",
    ),
    "onboarding_page_third_step_title": MessageLookupByLibrary.simpleMessage(
      "Meet Your AI Compass",
    ),
  };
}
