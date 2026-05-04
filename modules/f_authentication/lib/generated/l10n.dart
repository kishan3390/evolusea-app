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

class FAuthenticationStrings {
  FAuthenticationStrings();

  static FAuthenticationStrings? _current;

  static FAuthenticationStrings get current {
    assert(
      _current != null,
      'No instance of FAuthenticationStrings was loaded. Try to initialize the FAuthenticationStrings delegate before accessing FAuthenticationStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FAuthenticationStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FAuthenticationStrings();
      FAuthenticationStrings._current = instance;

      return instance;
    });
  }

  static FAuthenticationStrings of(BuildContext context) {
    final instance = FAuthenticationStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FAuthenticationStrings present in the widget tree. Did you add FAuthenticationStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FAuthenticationStrings? maybeOf(BuildContext context) {
    return Localizations.of<FAuthenticationStrings>(
      context,
      FAuthenticationStrings,
    );
  }

  /// `Email is already taken.`
  String get email_taken_error_message {
    return Intl.message(
      'Email is already taken.',
      name: 'email_taken_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Google`
  String get google_sign_in_button_semantics_label {
    return Intl.message(
      'Sign in with Google',
      name: 'google_sign_in_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Apple`
  String get apple_sign_in_button_semantics_label {
    return Intl.message(
      'Sign in with Apple',
      name: 'apple_sign_in_button_semantics_label',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t process your request right now. Try again in a bit.`
  String get reset_password_too_many_requests_error_message {
    return Intl.message(
      'Couldn’t process your request right now. Try again in a bit.',
      name: 'reset_password_too_many_requests_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Try again in a bit.`
  String get reset_password_generic_error_message {
    return Intl.message(
      'Something went wrong. Try again in a bit.',
      name: 'reset_password_generic_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect email or password. Please try again.`
  String get reauthenticate_popup_wrong_password_error_message {
    return Intl.message(
      'Incorrect email or password. Please try again.',
      name: 'reauthenticate_popup_wrong_password_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t process your request right now. Try again in a bit.`
  String get reauthenticate_popup_too_many_requests_error_message {
    return Intl.message(
      'Couldn’t process your request right now. Try again in a bit.',
      name: 'reauthenticate_popup_too_many_requests_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Try again in a bit.`
  String get reauthenticate_popup_generic_error_message {
    return Intl.message(
      'Something went wrong. Try again in a bit.',
      name: 'reauthenticate_popup_generic_error_message',
      desc: '',
      args: [],
    );
  }

  /// `A calm space to begin`
  String get landing_page_header {
    return Intl.message(
      'A calm space to begin',
      name: 'landing_page_header',
      desc: '',
      args: [],
    );
  }

  /// `Take a breath and settle into self-care and self-growth, mindful of the moment you’re in. Ready for a small step?`
  String get landing_page_description {
    return Intl.message(
      'Take a breath and settle into self-care and self-growth, mindful of the moment you’re in. Ready for a small step?',
      name: 'landing_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get landing_page_login_button_label {
    return Intl.message(
      'Log in',
      name: 'landing_page_login_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get landing_page_register_button_label {
    return Intl.message(
      'Register',
      name: 'landing_page_register_button_label',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get landing_page_or_label {
    return Intl.message(
      'or',
      name: 'landing_page_or_label',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you agree to our <a href='{termsAndConditionsUrl}'>Terms & Conditions</a> and acknowledge you've read our <a href='{privacyPolicyUrl}'>Privacy Policy</a>.`
  String landing_page_accept_legal_disclaimer(
    Object termsAndConditionsUrl,
    Object privacyPolicyUrl,
  ) {
    return Intl.message(
      'By continuing, you agree to our <a href=\'$termsAndConditionsUrl\'>Terms & Conditions</a> and acknowledge you\'ve read our <a href=\'$privacyPolicyUrl\'>Privacy Policy</a>.',
      name: 'landing_page_accept_legal_disclaimer',
      desc: '',
      args: [termsAndConditionsUrl, privacyPolicyUrl],
    );
  }

  /// `I accept Evolusea’s <a href='{privacyPolicyUrl}'>Privacy Policy</a> and <a href='{termsAndConditionsUrl}'>Terms & Conditions</a>.`
  String register_page_accept_legal_disclaimer(
    Object privacyPolicyUrl,
    Object termsAndConditionsUrl,
  ) {
    return Intl.message(
      'I accept Evolusea’s <a href=\'$privacyPolicyUrl\'>Privacy Policy</a> and <a href=\'$termsAndConditionsUrl\'>Terms & Conditions</a>.',
      name: 'register_page_accept_legal_disclaimer',
      desc: '',
      args: [privacyPolicyUrl, termsAndConditionsUrl],
    );
  }

  /// `Confirm your email address`
  String get verify_email_page_email_verification_header {
    return Intl.message(
      'Confirm your email address',
      name: 'verify_email_page_email_verification_header',
      desc: '',
      args: [],
    );
  }

  /// `Check your email`
  String get verify_email_page_reset_password_header {
    return Intl.message(
      'Check your email',
      name: 'verify_email_page_reset_password_header',
      desc: '',
      args: [],
    );
  }

  /// `We have sent a registration confirmation to your email:`
  String get verify_email_page_email_verification_message_start {
    return Intl.message(
      'We have sent a registration confirmation to your email:',
      name: 'verify_email_page_email_verification_message_start',
      desc: '',
      args: [],
    );
  }

  /// `We have sent a password reset confirmation to your email:`
  String get verify_email_page_reset_password_message_start {
    return Intl.message(
      'We have sent a password reset confirmation to your email:',
      name: 'verify_email_page_reset_password_message_start',
      desc: '',
      args: [],
    );
  }

  /// `. Please follow the link to continue creating your profile.`
  String get verify_email_page_email_verification_message_end {
    return Intl.message(
      '. Please follow the link to continue creating your profile.',
      name: 'verify_email_page_email_verification_message_end',
      desc: '',
      args: [],
    );
  }

  /// `. Please follow the link within 1 hour to create a new password.`
  String get verify_email_page_reset_password_message_end {
    return Intl.message(
      '. Please follow the link within 1 hour to create a new password.',
      name: 'verify_email_page_reset_password_message_end',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{You can send an email again in {count} second} other{You can send an email again in {count} seconds}}`
  String verify_email_page_button_send_again_with_delay(num count) {
    return Intl.plural(
      count,
      one: 'You can send an email again in $count second',
      other: 'You can send an email again in $count seconds',
      name: 'verify_email_page_button_send_again_with_delay',
      desc: '',
      args: [count],
    );
  }

  /// `Didn’t receive the email?`
  String get verify_email_page_email_not_received_label {
    return Intl.message(
      'Didn’t receive the email?',
      name: 'verify_email_page_email_not_received_label',
      desc: '',
      args: [],
    );
  }

  /// `Please check your spam or`
  String get verify_email_page_check_spam_label {
    return Intl.message(
      'Please check your spam or',
      name: 'verify_email_page_check_spam_label',
      desc: '',
      args: [],
    );
  }

  /// `Email was sent successfully`
  String get verify_email_page_email_sent {
    return Intl.message(
      'Email was sent successfully',
      name: 'verify_email_page_email_sent',
      desc: '',
      args: [],
    );
  }

  /// `Email was not sent. Please try again`
  String get verify_email_page_email_failed {
    return Intl.message(
      'Email was not sent. Please try again',
      name: 'verify_email_page_email_failed',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again`
  String get verify_email_page_generic_error {
    return Intl.message(
      'Something went wrong. Please try again',
      name: 'verify_email_page_generic_error',
      desc: '',
      args: [],
    );
  }

  /// `Resend it`
  String get verify_email_page_resend_button_title {
    return Intl.message(
      'Resend it',
      name: 'verify_email_page_resend_button_title',
      desc: '',
      args: [],
    );
  }

  /// `The link has been sent again`
  String get verify_email_page_success_dialog_title {
    return Intl.message(
      'The link has been sent again',
      name: 'verify_email_page_success_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Check your spam folder as well. If you still haven’t received the message, please verify your email address.`
  String get verify_email_page_success_dialog_message {
    return Intl.message(
      'Check your spam folder as well. If you still haven’t received the message, please verify your email address.',
      name: 'verify_email_page_success_dialog_message',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get verify_email_dialog_button_ok {
    return Intl.message(
      'OK',
      name: 'verify_email_dialog_button_ok',
      desc: '',
      args: [],
    );
  }

  /// `Return to login page`
  String get verify_email_page_reset_password_button_title {
    return Intl.message(
      'Return to login page',
      name: 'verify_email_page_reset_password_button_title',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get reset_password_page_email_field_label {
    return Intl.message(
      'Email',
      name: 'reset_password_page_email_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get reset_password_page_submit_button_label {
    return Intl.message(
      'Reset password',
      name: 'reset_password_page_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Password reset link sent. Check your email.`
  String get reset_password_page_success_snack_bar_message {
    return Intl.message(
      'Password reset link sent. Check your email.',
      name: 'reset_password_page_success_snack_bar_message',
      desc: '',
      args: [],
    );
  }

  /// `Wait a moment before sending another email.`
  String get reset_password_page_error_snack_bar_message {
    return Intl.message(
      'Wait a moment before sending another email.',
      name: 'reset_password_page_error_snack_bar_message',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get reset_password_page_header {
    return Intl.message(
      'Reset password',
      name: 'reset_password_page_header',
      desc: '',
      args: [],
    );
  }

  /// `Enter the email associated with your account and we will send you a message with instructions to reset your password.`
  String get reset_password_page_description {
    return Intl.message(
      'Enter the email associated with your account and we will send you a message with instructions to reset your password.',
      name: 'reset_password_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address`
  String get reset_password_page_email_field_hint {
    return Intl.message(
      'Enter your email address',
      name: 'reset_password_page_email_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_page_title {
    return Intl.message('Login', name: 'login_page_title', desc: '', args: []);
  }

  /// `One small step to begin`
  String get login_page_subtitle {
    return Intl.message(
      'One small step to begin',
      name: 'login_page_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get login_page_email_field_label {
    return Intl.message(
      'Email',
      name: 'login_page_email_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address`
  String get login_page_email_field_hint {
    return Intl.message(
      'Enter your email address',
      name: 'login_page_email_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get login_page_password_field_label {
    return Intl.message(
      'Password',
      name: 'login_page_password_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get login_page_password_field_hint {
    return Intl.message(
      'Enter your password',
      name: 'login_page_password_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your password?`
  String get login_page_reset_password_description {
    return Intl.message(
      'Forgot your password?',
      name: 'login_page_reset_password_description',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get login_page_submit_button_label {
    return Intl.message(
      'Log in',
      name: 'login_page_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Create an account`
  String get register_page_title {
    return Intl.message(
      'Create an account',
      name: 'register_page_title',
      desc: '',
      args: [],
    );
  }

  /// `A few details and you’re in. We’ll guide you.`
  String get register_page_subtitle {
    return Intl.message(
      'A few details and you’re in. We’ll guide you.',
      name: 'register_page_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get register_page_email_field_label {
    return Intl.message(
      'Email',
      name: 'register_page_email_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get register_page_password_field_label {
    return Intl.message(
      'Password',
      name: 'register_page_password_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Create account`
  String get register_page_submit_button_label {
    return Intl.message(
      'Create account',
      name: 'register_page_submit_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 8 characters.`
  String get register_page_password_rule_min_8_characters {
    return Intl.message(
      'Minimum 8 characters.',
      name: 'register_page_password_rule_min_8_characters',
      desc: '',
      args: [],
    );
  }

  /// `At least one uppercase letter.`
  String get register_page_password_rule_min_1_uppercase_letter {
    return Intl.message(
      'At least one uppercase letter.',
      name: 'register_page_password_rule_min_1_uppercase_letter',
      desc: '',
      args: [],
    );
  }

  /// `At least one lowercase letter.`
  String get register_page_password_rule_min_1_lowercase_letter {
    return Intl.message(
      'At least one lowercase letter.',
      name: 'register_page_password_rule_min_1_lowercase_letter',
      desc: '',
      args: [],
    );
  }

  /// `At least one number.`
  String get register_page_password_rule_min_1_number {
    return Intl.message(
      'At least one number.',
      name: 'register_page_password_rule_min_1_number',
      desc: '',
      args: [],
    );
  }

  /// `At least one special character.`
  String get register_page_password_rule_min_1_special_character {
    return Intl.message(
      'At least one special character.',
      name: 'register_page_password_rule_min_1_special_character',
      desc: '',
      args: [],
    );
  }

  /// `I accept Evolusea’s`
  String get register_page_accept_legal_disclaimer_start {
    return Intl.message(
      'I accept Evolusea’s',
      name: 'register_page_accept_legal_disclaimer_start',
      desc: '',
      args: [],
    );
  }

  /// `and`
  String get register_page_accept_legal_disclaimer_conjunction {
    return Intl.message(
      'and',
      name: 'register_page_accept_legal_disclaimer_conjunction',
      desc: '',
      args: [],
    );
  }

  /// `.`
  String get register_page_accept_legal_disclaimer_end {
    return Intl.message(
      '.',
      name: 'register_page_accept_legal_disclaimer_end',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get register_page_accept_legal_disclaimer_terms_and_conditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'register_page_accept_legal_disclaimer_terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get register_page_accept_legal_disclaimer_privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'register_page_accept_legal_disclaimer_privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Please accept to proceed.`
  String get register_page_accept_legal_disclaimer_error_message {
    return Intl.message(
      'Please accept to proceed.',
      name: 'register_page_accept_legal_disclaimer_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get delete_account_page_title {
    return Intl.message(
      'Delete account',
      name: 'delete_account_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account? Once deleted, you won’t be able to undo this, and you’ll lose access to the app along with all your saved data and preferences\n\nIf you wish to proceed enter your password in the field below:`
  String get delete_account_email_page_description {
    return Intl.message(
      'Are you sure you want to delete your account? Once deleted, you won’t be able to undo this, and you’ll lose access to the app along with all your saved data and preferences\n\nIf you wish to proceed enter your password in the field below:',
      name: 'delete_account_email_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Deleting an account might require re-authentication. If you want to proceed with account deletion process, please click the button below.`
  String get delete_account_provider_page_description {
    return Intl.message(
      'Deleting an account might require re-authentication. If you want to proceed with account deletion process, please click the button below.',
      name: 'delete_account_provider_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get delete_account_page_input_password_name {
    return Intl.message(
      'Password',
      name: 'delete_account_page_input_password_name',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get delete_account_page_button {
    return Intl.message(
      'Delete account',
      name: 'delete_account_page_button',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password.`
  String get delete_account_page_password_input_validation_password_invalid {
    return Intl.message(
      'Incorrect password.',
      name: 'delete_account_page_password_input_validation_password_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Couldn’t process your request right now. Try again in a bit.`
  String get delete_account_page_too_many_requests_error_message {
    return Intl.message(
      'Couldn’t process your request right now. Try again in a bit.',
      name: 'delete_account_page_too_many_requests_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Try again in a bit.`
  String get delete_account_page_generic_error_message {
    return Intl.message(
      'Something went wrong. Try again in a bit.',
      name: 'delete_account_page_generic_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Given credentials do not match currently logged user. Try again with a proper credentials.`
  String get delete_account_page_user_mismatch_error_message {
    return Intl.message(
      'Given credentials do not match currently logged user. Try again with a proper credentials.',
      name: 'delete_account_page_user_mismatch_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Your account has been deleted`
  String get delete_account_page_success_snackbar_message {
    return Intl.message(
      'Your account has been deleted',
      name: 'delete_account_page_success_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get delete_account_page_confirm_dialog_title {
    return Intl.message(
      'Delete account',
      name: 'delete_account_page_confirm_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get delete_account_page_confirm_dialog_description {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'delete_account_page_confirm_dialog_description',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get delete_account_page_confirm_dialog_action_cancel {
    return Intl.message(
      'Cancel',
      name: 'delete_account_page_confirm_dialog_action_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete_account_page_confirm_dialog_action_delete {
    return Intl.message(
      'Delete',
      name: 'delete_account_page_confirm_dialog_action_delete',
      desc: '',
      args: [],
    );
  }

  /// `Password doesn’t meet the requirements`
  String get incorrect_password_message {
    return Intl.message(
      'Password doesn’t meet the requirements',
      name: 'incorrect_password_message',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get change_password_page_title {
    return Intl.message(
      'Change password',
      name: 'change_password_page_title',
      desc: '',
      args: [],
    );
  }

  /// `Please set your new password. The new password will be used when logging in.`
  String get change_password_page_description {
    return Intl.message(
      'Please set your new password. The new password will be used when logging in.',
      name: 'change_password_page_description',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get change_password_page_current_password_field_label {
    return Intl.message(
      'Current password',
      name: 'change_password_page_current_password_field_label',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get change_password_page_new_password_field_label {
    return Intl.message(
      'New password',
      name: 'change_password_page_new_password_field_label',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get change_password_page_current_password_field_hint {
    return Intl.message(
      'Current password',
      name: 'change_password_page_current_password_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get change_password_page_new_password_field_hint {
    return Intl.message(
      'New password',
      name: 'change_password_page_new_password_field_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save new password`
  String get change_password_page_button_save {
    return Intl.message(
      'Save new password',
      name: 'change_password_page_button_save',
      desc: '',
      args: [],
    );
  }

  /// `Your password has been changed`
  String get change_password_page_success_snackbar_message {
    return Intl.message(
      'Your password has been changed',
      name: 'change_password_page_success_snackbar_message',
      desc: '',
      args: [],
    );
  }

  /// `Password should have at least 8 characters`
  String get password_too_short_validation_message {
    return Intl.message(
      'Password should have at least 8 characters',
      name: 'password_too_short_validation_message',
      desc: '',
      args: [],
    );
  }

  /// `Password field can't be empty`
  String get password_empty_validation_message {
    return Intl.message(
      'Password field can\'t be empty',
      name: 'password_empty_validation_message',
      desc: '',
      args: [],
    );
  }

  /// `Step 2 - item {index}`
  String personal_data_onboarding_page_step_2(Object index) {
    return Intl.message(
      'Step 2 - item $index',
      name: 'personal_data_onboarding_page_step_2',
      desc: '',
      args: [index],
    );
  }

  /// `Step 3`
  String get personal_data_onboarding_page_step_3 {
    return Intl.message(
      'Step 3',
      name: 'personal_data_onboarding_page_step_3',
      desc: '',
      args: [],
    );
  }

  /// `Personal details saved successfully!`
  String get personal_data_onboarding_page_success_snackbar {
    return Intl.message(
      'Personal details saved successfully!',
      name: 'personal_data_onboarding_page_success_snackbar',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get personal_data_onboarding_page_field_name {
    return Intl.message(
      'Name',
      name: 'personal_data_onboarding_page_field_name',
      desc: '',
      args: [],
    );
  }

  /// `Surname`
  String get personal_data_onboarding_page_field_surname {
    return Intl.message(
      'Surname',
      name: 'personal_data_onboarding_page_field_surname',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get language_selection_page_continue_button_label {
    return Intl.message(
      'Continue',
      name: 'language_selection_page_continue_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Lets start in your language`
  String get language_selection_page_title {
    return Intl.message(
      'Lets start in your language',
      name: 'language_selection_page_title',
      desc: '',
      args: [],
    );
  }

  /// `We’ll use it across the app. You can change it anytime`
  String get language_selection_page_subtitle {
    return Intl.message(
      'We’ll use it across the app. You can change it anytime',
      name: 'language_selection_page_subtitle',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate
    extends LocalizationsDelegate<FAuthenticationStrings> {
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
  Future<FAuthenticationStrings> load(Locale locale) =>
      FAuthenticationStrings.load(locale);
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
