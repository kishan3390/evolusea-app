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

  static String m0(termsAndConditionsUrl, privacyPolicyUrl) =>
      "By continuing, you agree to our <a href=\'${termsAndConditionsUrl}\'>Terms & Conditions</a> and acknowledge you\'ve read our <a href=\'${privacyPolicyUrl}\'>Privacy Policy</a>.";

  static String m1(index) => "Step 2 - item ${index}";

  static String m2(privacyPolicyUrl, termsAndConditionsUrl) =>
      "I accept Evolusea’s <a href=\'${privacyPolicyUrl}\'>Privacy Policy</a> and <a href=\'${termsAndConditionsUrl}\'>Terms & Conditions</a>.";

  static String m3(count) =>
      "${Intl.plural(count, one: 'You can send an email again in ${count} second', other: 'You can send an email again in ${count} seconds')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Sign in with Apple"),
    "change_password_page_button_save": MessageLookupByLibrary.simpleMessage(
      "Save new password",
    ),
    "change_password_page_current_password_field_hint":
        MessageLookupByLibrary.simpleMessage("Current password"),
    "change_password_page_current_password_field_label":
        MessageLookupByLibrary.simpleMessage("Current password"),
    "change_password_page_description": MessageLookupByLibrary.simpleMessage(
      "Please set your new password. The new password will be used when logging in.",
    ),
    "change_password_page_new_password_field_hint":
        MessageLookupByLibrary.simpleMessage("New password"),
    "change_password_page_new_password_field_label":
        MessageLookupByLibrary.simpleMessage("New password"),
    "change_password_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Your password has been changed"),
    "change_password_page_title": MessageLookupByLibrary.simpleMessage(
      "Change password",
    ),
    "delete_account_email_page_description": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete your account? Once deleted, you won’t be able to undo this, and you’ll lose access to the app along with all your saved data and preferences\n\nIf you wish to proceed enter your password in the field below:",
    ),
    "delete_account_page_button": MessageLookupByLibrary.simpleMessage(
      "Delete account",
    ),
    "delete_account_page_confirm_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Cancel"),
    "delete_account_page_confirm_dialog_action_delete":
        MessageLookupByLibrary.simpleMessage("Delete"),
    "delete_account_page_confirm_dialog_description":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to delete your account?",
        ),
    "delete_account_page_confirm_dialog_title":
        MessageLookupByLibrary.simpleMessage("Delete account"),
    "delete_account_page_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Something went wrong. Try again in a bit.",
        ),
    "delete_account_page_input_password_name":
        MessageLookupByLibrary.simpleMessage("Password"),
    "delete_account_page_password_input_validation_password_invalid":
        MessageLookupByLibrary.simpleMessage("Incorrect password."),
    "delete_account_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Your account has been deleted"),
    "delete_account_page_title": MessageLookupByLibrary.simpleMessage(
      "Delete account",
    ),
    "delete_account_page_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Couldn’t process your request right now. Try again in a bit.",
        ),
    "delete_account_page_user_mismatch_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Given credentials do not match currently logged user. Try again with a proper credentials.",
        ),
    "delete_account_provider_page_description":
        MessageLookupByLibrary.simpleMessage(
          "Deleting an account might require re-authentication. If you want to proceed with account deletion process, please click the button below.",
        ),
    "email_taken_error_message": MessageLookupByLibrary.simpleMessage(
      "Email is already taken.",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Sign in with Google"),
    "incorrect_password_message": MessageLookupByLibrary.simpleMessage(
      "Password doesn’t meet the requirements",
    ),
    "landing_page_accept_legal_disclaimer": m0,
    "landing_page_description": MessageLookupByLibrary.simpleMessage(
      "Take a breath and settle into self-care and self-growth, mindful of the moment you’re in. Ready for a small step?",
    ),
    "landing_page_header": MessageLookupByLibrary.simpleMessage(
      "A calm space to begin",
    ),
    "landing_page_login_button_label": MessageLookupByLibrary.simpleMessage(
      "Log in",
    ),
    "landing_page_or_label": MessageLookupByLibrary.simpleMessage("or"),
    "landing_page_register_button_label": MessageLookupByLibrary.simpleMessage(
      "Register",
    ),
    "language_selection_page_continue_button_label":
        MessageLookupByLibrary.simpleMessage("Continue"),
    "language_selection_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "We’ll use it across the app. You can change it anytime",
    ),
    "language_selection_page_title": MessageLookupByLibrary.simpleMessage(
      "Lets start in your language",
    ),
    "login_page_email_field_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your email address",
    ),
    "login_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "Email",
    ),
    "login_page_password_field_hint": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "login_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "Password",
    ),
    "login_page_reset_password_description":
        MessageLookupByLibrary.simpleMessage("Forgot your password?"),
    "login_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Log in",
    ),
    "login_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "One small step to begin",
    ),
    "login_page_title": MessageLookupByLibrary.simpleMessage("Login"),
    "password_empty_validation_message": MessageLookupByLibrary.simpleMessage(
      "Password field can\'t be empty",
    ),
    "password_too_short_validation_message":
        MessageLookupByLibrary.simpleMessage(
          "Password should have at least 8 characters",
        ),
    "personal_data_onboarding_page_field_name":
        MessageLookupByLibrary.simpleMessage("Name"),
    "personal_data_onboarding_page_field_surname":
        MessageLookupByLibrary.simpleMessage("Surname"),
    "personal_data_onboarding_page_step_2": m1,
    "personal_data_onboarding_page_step_3":
        MessageLookupByLibrary.simpleMessage("Step 3"),
    "personal_data_onboarding_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "Personal details saved successfully!",
        ),
    "reauthenticate_popup_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Something went wrong. Try again in a bit.",
        ),
    "reauthenticate_popup_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Couldn’t process your request right now. Try again in a bit.",
        ),
    "reauthenticate_popup_wrong_password_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Incorrect email or password. Please try again.",
        ),
    "register_page_accept_legal_disclaimer": m2,
    "register_page_accept_legal_disclaimer_conjunction":
        MessageLookupByLibrary.simpleMessage("and"),
    "register_page_accept_legal_disclaimer_end":
        MessageLookupByLibrary.simpleMessage("."),
    "register_page_accept_legal_disclaimer_error_message":
        MessageLookupByLibrary.simpleMessage("Please accept to proceed."),
    "register_page_accept_legal_disclaimer_privacy_policy":
        MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "register_page_accept_legal_disclaimer_start":
        MessageLookupByLibrary.simpleMessage("I accept Evolusea’s"),
    "register_page_accept_legal_disclaimer_terms_and_conditions":
        MessageLookupByLibrary.simpleMessage("Terms & Conditions"),
    "register_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "Email",
    ),
    "register_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "Password",
    ),
    "register_page_password_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage("At least one lowercase letter."),
    "register_page_password_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("At least one number."),
    "register_page_password_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage("At least one special character."),
    "register_page_password_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage("At least one uppercase letter."),
    "register_page_password_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("Minimum 8 characters."),
    "register_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Create account",
    ),
    "register_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "A few details and you’re in. We’ll guide you.",
    ),
    "register_page_title": MessageLookupByLibrary.simpleMessage(
      "Create an account",
    ),
    "reset_password_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Something went wrong. Try again in a bit.",
        ),
    "reset_password_page_description": MessageLookupByLibrary.simpleMessage(
      "Enter the email associated with your account and we will send you a message with instructions to reset your password.",
    ),
    "reset_password_page_email_field_hint":
        MessageLookupByLibrary.simpleMessage("Enter your email address"),
    "reset_password_page_email_field_label":
        MessageLookupByLibrary.simpleMessage("Email"),
    "reset_password_page_error_snack_bar_message":
        MessageLookupByLibrary.simpleMessage(
          "Wait a moment before sending another email.",
        ),
    "reset_password_page_header": MessageLookupByLibrary.simpleMessage(
      "Reset password",
    ),
    "reset_password_page_submit_button_label":
        MessageLookupByLibrary.simpleMessage("Reset password"),
    "reset_password_page_success_snack_bar_message":
        MessageLookupByLibrary.simpleMessage(
          "Password reset link sent. Check your email.",
        ),
    "reset_password_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Couldn’t process your request right now. Try again in a bit.",
        ),
    "verify_email_dialog_button_ok": MessageLookupByLibrary.simpleMessage("OK"),
    "verify_email_page_button_send_again_with_delay": m3,
    "verify_email_page_check_spam_label": MessageLookupByLibrary.simpleMessage(
      "Please check your spam or",
    ),
    "verify_email_page_email_failed": MessageLookupByLibrary.simpleMessage(
      "Email was not sent. Please try again",
    ),
    "verify_email_page_email_not_received_label":
        MessageLookupByLibrary.simpleMessage("Didn’t receive the email?"),
    "verify_email_page_email_sent": MessageLookupByLibrary.simpleMessage(
      "Email was sent successfully",
    ),
    "verify_email_page_email_verification_header":
        MessageLookupByLibrary.simpleMessage("Confirm your email address"),
    "verify_email_page_email_verification_message_end":
        MessageLookupByLibrary.simpleMessage(
          ". Please follow the link to continue creating your profile.",
        ),
    "verify_email_page_email_verification_message_start":
        MessageLookupByLibrary.simpleMessage(
          "We have sent a registration confirmation to your email:",
        ),
    "verify_email_page_generic_error": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again",
    ),
    "verify_email_page_resend_button_title":
        MessageLookupByLibrary.simpleMessage("Resend it"),
    "verify_email_page_reset_password_button_title":
        MessageLookupByLibrary.simpleMessage("Return to login page"),
    "verify_email_page_reset_password_header":
        MessageLookupByLibrary.simpleMessage("Check your email"),
    "verify_email_page_reset_password_message_end":
        MessageLookupByLibrary.simpleMessage(
          ". Please follow the link within 1 hour to create a new password.",
        ),
    "verify_email_page_reset_password_message_start":
        MessageLookupByLibrary.simpleMessage(
          "We have sent a password reset confirmation to your email:",
        ),
    "verify_email_page_success_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Check your spam folder as well. If you still haven’t received the message, please verify your email address.",
        ),
    "verify_email_page_success_dialog_title":
        MessageLookupByLibrary.simpleMessage("The link has been sent again"),
  };
}
