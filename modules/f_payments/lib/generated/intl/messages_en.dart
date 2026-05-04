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

  static String m0(storeName) =>
      "Plan renews automatically. Cancel via the ${storeName}";

  static String m1(price, period) => "${price} / ${period}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "google_play": MessageLookupByLibrary.simpleMessage("Google Play"),
    "payment_error_backend": MessageLookupByLibrary.simpleMessage(
      "A server error occurred. Please try again later.",
    ),
    "payment_error_initialization": MessageLookupByLibrary.simpleMessage(
      "Payment service could not be initialized. Please try again later.",
    ),
    "payment_error_network": MessageLookupByLibrary.simpleMessage(
      "Network error. Please check your internet connection and try again.",
    ),
    "payment_error_payment_pending": MessageLookupByLibrary.simpleMessage(
      "Your payment is pending.",
    ),
    "payment_error_product_already_purchased": MessageLookupByLibrary.simpleMessage(
      "You already own this product. Please restore your purchases if you don\'t see it.",
    ),
    "payment_error_product_not_available": MessageLookupByLibrary.simpleMessage(
      "This product is not available for purchase at this time. Please try again later.",
    ),
    "payment_error_products": MessageLookupByLibrary.simpleMessage(
      "Unable to load products. Please check your connection and try again.",
    ),
    "payment_error_purchase_belongs_to_other_user":
        MessageLookupByLibrary.simpleMessage(
          "This purchase belongs to another account. Please log in with the correct account or restore purchases.",
        ),
    "payment_error_purchase_cancelled": MessageLookupByLibrary.simpleMessage(
      "Purchase was cancelled. You were not charged.",
    ),
    "payment_error_purchase_generic": MessageLookupByLibrary.simpleMessage(
      "An error occurred while processing your purchase. Please try again.",
    ),
    "payment_error_purchase_invalid": MessageLookupByLibrary.simpleMessage(
      "The purchase could not be completed. Please check your payment method and try again.",
    ),
    "payment_error_purchase_not_allowed": MessageLookupByLibrary.simpleMessage(
      "Purchases are not allowed on this device. Please check your device settings and try again.",
    ),
    "payment_error_receipt": MessageLookupByLibrary.simpleMessage(
      "There was a problem with your receipt. Please try restoring your purchases.",
    ),
    "payment_error_restore": MessageLookupByLibrary.simpleMessage(
      "Unable to restore purchases. Please try again later.",
    ),
    "payment_error_store": MessageLookupByLibrary.simpleMessage(
      "There was a problem connecting to the store. Please try again later.",
    ),
    "payment_error_unknown": MessageLookupByLibrary.simpleMessage(
      "An unexpected error occurred. Please try again later.",
    ),
    "payment_error_user_identifier": MessageLookupByLibrary.simpleMessage(
      "There was a problem with your account. Please try again.",
    ),
    "paywall_page_button_label": MessageLookupByLibrary.simpleMessage(
      "Go Premium",
    ),
    "paywall_page_content_disclaimer": m0,
    "paywall_page_content_title": MessageLookupByLibrary.simpleMessage(
      "What you will get:",
    ),
    "paywall_page_error_message": MessageLookupByLibrary.simpleMessage(
      "An error occurred while purchasing the subscription",
    ),
    "paywall_page_header_chip_label": MessageLookupByLibrary.simpleMessage(
      "Premium",
    ),
    "paywall_page_header_description": MessageLookupByLibrary.simpleMessage(
      "Let the balance and inner peace become your true companion with more tailored steps and gentle check-ins.",
    ),
    "paywall_page_header_title": MessageLookupByLibrary.simpleMessage(
      "Guidance that grows with you",
    ),
    "paywall_page_price_per_period": m1,
    "paywall_page_restore_button_label": MessageLookupByLibrary.simpleMessage(
      "Restore purchase",
    ),
    "paywall_page_subscription_purchased_message":
        MessageLookupByLibrary.simpleMessage("Premium purchased successfully!"),
    "paywall_page_subscription_purchased_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "Premium purchased successfully, but not synced. Please restart the app.",
        ),
    "paywall_page_subscription_restored_message":
        MessageLookupByLibrary.simpleMessage(
          "Subscription restored successfully!",
        ),
    "paywall_page_subscription_restored_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "Subscription restored successfully, but not synced. Please restart the app.",
        ),
    "paywall_page_subscription_restored_message_no_subscriptions":
        MessageLookupByLibrary.simpleMessage(
          "No eligible purchases found to restore.",
        ),
    "premium_benefits_unlimited_chat_description":
        MessageLookupByLibrary.simpleMessage("Talk to AI Compass anytime"),
    "premium_benefits_unlimited_chat_title":
        MessageLookupByLibrary.simpleMessage("No chat limits"),
    "premium_benefits_unlimited_journal_description":
        MessageLookupByLibrary.simpleMessage("Write as many notes as you like"),
    "premium_benefits_unlimited_journal_title":
        MessageLookupByLibrary.simpleMessage("No journal limits"),
    "premium_benefits_unlimited_quotes_description":
        MessageLookupByLibrary.simpleMessage(
          "Explore all quotes for quick inspiration",
        ),
    "premium_benefits_unlimited_quotes_title":
        MessageLookupByLibrary.simpleMessage("Get access to quotes library"),
    "premium_benefits_unlimited_vision_boards_description":
        MessageLookupByLibrary.simpleMessage(
          "Create as many boards as you need",
        ),
    "premium_benefits_unlimited_vision_boards_title":
        MessageLookupByLibrary.simpleMessage("No vision boards limit"),
    "premium_benefits_unlimited_wisdom_stories_description":
        MessageLookupByLibrary.simpleMessage(
          "Read all stories, tailored to you",
        ),
    "premium_benefits_unlimited_wisdom_stories_title":
        MessageLookupByLibrary.simpleMessage(
          "Get access to all wisdom stories",
        ),
  };
}
