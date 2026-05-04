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

class FPaymentsStrings {
  FPaymentsStrings();

  static FPaymentsStrings? _current;

  static FPaymentsStrings get current {
    assert(
      _current != null,
      'No instance of FPaymentsStrings was loaded. Try to initialize the FPaymentsStrings delegate before accessing FPaymentsStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<FPaymentsStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = FPaymentsStrings();
      FPaymentsStrings._current = instance;

      return instance;
    });
  }

  static FPaymentsStrings of(BuildContext context) {
    final instance = FPaymentsStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of FPaymentsStrings present in the widget tree. Did you add FPaymentsStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static FPaymentsStrings? maybeOf(BuildContext context) {
    return Localizations.of<FPaymentsStrings>(context, FPaymentsStrings);
  }

  /// `No chat limits`
  String get premium_benefits_unlimited_chat_title {
    return Intl.message(
      'No chat limits',
      name: 'premium_benefits_unlimited_chat_title',
      desc: '',
      args: [],
    );
  }

  /// `Get access to quotes library`
  String get premium_benefits_unlimited_quotes_title {
    return Intl.message(
      'Get access to quotes library',
      name: 'premium_benefits_unlimited_quotes_title',
      desc: '',
      args: [],
    );
  }

  /// `No journal limits`
  String get premium_benefits_unlimited_journal_title {
    return Intl.message(
      'No journal limits',
      name: 'premium_benefits_unlimited_journal_title',
      desc: '',
      args: [],
    );
  }

  /// `No vision boards limit`
  String get premium_benefits_unlimited_vision_boards_title {
    return Intl.message(
      'No vision boards limit',
      name: 'premium_benefits_unlimited_vision_boards_title',
      desc: '',
      args: [],
    );
  }

  /// `Get access to all wisdom stories`
  String get premium_benefits_unlimited_wisdom_stories_title {
    return Intl.message(
      'Get access to all wisdom stories',
      name: 'premium_benefits_unlimited_wisdom_stories_title',
      desc: '',
      args: [],
    );
  }

  /// `Talk to AI Compass anytime`
  String get premium_benefits_unlimited_chat_description {
    return Intl.message(
      'Talk to AI Compass anytime',
      name: 'premium_benefits_unlimited_chat_description',
      desc: '',
      args: [],
    );
  }

  /// `Explore all quotes for quick inspiration`
  String get premium_benefits_unlimited_quotes_description {
    return Intl.message(
      'Explore all quotes for quick inspiration',
      name: 'premium_benefits_unlimited_quotes_description',
      desc: '',
      args: [],
    );
  }

  /// `Write as many notes as you like`
  String get premium_benefits_unlimited_journal_description {
    return Intl.message(
      'Write as many notes as you like',
      name: 'premium_benefits_unlimited_journal_description',
      desc: '',
      args: [],
    );
  }

  /// `Create as many boards as you need`
  String get premium_benefits_unlimited_vision_boards_description {
    return Intl.message(
      'Create as many boards as you need',
      name: 'premium_benefits_unlimited_vision_boards_description',
      desc: '',
      args: [],
    );
  }

  /// `Read all stories, tailored to you`
  String get premium_benefits_unlimited_wisdom_stories_description {
    return Intl.message(
      'Read all stories, tailored to you',
      name: 'premium_benefits_unlimited_wisdom_stories_description',
      desc: '',
      args: [],
    );
  }

  /// `Go Premium`
  String get paywall_page_button_label {
    return Intl.message(
      'Go Premium',
      name: 'paywall_page_button_label',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while purchasing the subscription`
  String get paywall_page_error_message {
    return Intl.message(
      'An error occurred while purchasing the subscription',
      name: 'paywall_page_error_message',
      desc: '',
      args: [],
    );
  }

  /// `Guidance that grows with you`
  String get paywall_page_header_title {
    return Intl.message(
      'Guidance that grows with you',
      name: 'paywall_page_header_title',
      desc: '',
      args: [],
    );
  }

  /// `Let the balance and inner peace become your true companion with more tailored steps and gentle check-ins.`
  String get paywall_page_header_description {
    return Intl.message(
      'Let the balance and inner peace become your true companion with more tailored steps and gentle check-ins.',
      name: 'paywall_page_header_description',
      desc: '',
      args: [],
    );
  }

  /// `Premium`
  String get paywall_page_header_chip_label {
    return Intl.message(
      'Premium',
      name: 'paywall_page_header_chip_label',
      desc: '',
      args: [],
    );
  }

  /// `What you will get:`
  String get paywall_page_content_title {
    return Intl.message(
      'What you will get:',
      name: 'paywall_page_content_title',
      desc: '',
      args: [],
    );
  }

  /// `Plan renews automatically. Cancel via the {storeName}`
  String paywall_page_content_disclaimer(Object storeName) {
    return Intl.message(
      'Plan renews automatically. Cancel via the $storeName',
      name: 'paywall_page_content_disclaimer',
      desc: '',
      args: [storeName],
    );
  }

  /// `App Store`
  String get app_store {
    return Intl.message('App Store', name: 'app_store', desc: '', args: []);
  }

  /// `Google Play`
  String get google_play {
    return Intl.message('Google Play', name: 'google_play', desc: '', args: []);
  }

  /// `{price} / {period}`
  String paywall_page_price_per_period(Object price, Object period) {
    return Intl.message(
      '$price / $period',
      name: 'paywall_page_price_per_period',
      desc: '',
      args: [price, period],
    );
  }

  /// `Restore purchase`
  String get paywall_page_restore_button_label {
    return Intl.message(
      'Restore purchase',
      name: 'paywall_page_restore_button_label',
      desc: '',
      args: [],
    );
  }

  /// `Purchase was cancelled. You were not charged.`
  String get payment_error_purchase_cancelled {
    return Intl.message(
      'Purchase was cancelled. You were not charged.',
      name: 'payment_error_purchase_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Purchases are not allowed on this device. Please check your device settings and try again.`
  String get payment_error_purchase_not_allowed {
    return Intl.message(
      'Purchases are not allowed on this device. Please check your device settings and try again.',
      name: 'payment_error_purchase_not_allowed',
      desc: '',
      args: [],
    );
  }

  /// `The purchase could not be completed. Please check your payment method and try again.`
  String get payment_error_purchase_invalid {
    return Intl.message(
      'The purchase could not be completed. Please check your payment method and try again.',
      name: 'payment_error_purchase_invalid',
      desc: '',
      args: [],
    );
  }

  /// `This product is not available for purchase at this time. Please try again later.`
  String get payment_error_product_not_available {
    return Intl.message(
      'This product is not available for purchase at this time. Please try again later.',
      name: 'payment_error_product_not_available',
      desc: '',
      args: [],
    );
  }

  /// `You already own this product. Please restore your purchases if you don't see it.`
  String get payment_error_product_already_purchased {
    return Intl.message(
      'You already own this product. Please restore your purchases if you don\'t see it.',
      name: 'payment_error_product_already_purchased',
      desc: '',
      args: [],
    );
  }

  /// `Your payment is pending.`
  String get payment_error_payment_pending {
    return Intl.message(
      'Your payment is pending.',
      name: 'payment_error_payment_pending',
      desc: '',
      args: [],
    );
  }

  /// `This purchase belongs to another account. Please log in with the correct account or restore purchases.`
  String get payment_error_purchase_belongs_to_other_user {
    return Intl.message(
      'This purchase belongs to another account. Please log in with the correct account or restore purchases.',
      name: 'payment_error_purchase_belongs_to_other_user',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred while processing your purchase. Please try again.`
  String get payment_error_purchase_generic {
    return Intl.message(
      'An error occurred while processing your purchase. Please try again.',
      name: 'payment_error_purchase_generic',
      desc: '',
      args: [],
    );
  }

  /// `Network error. Please check your internet connection and try again.`
  String get payment_error_network {
    return Intl.message(
      'Network error. Please check your internet connection and try again.',
      name: 'payment_error_network',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with your receipt. Please try restoring your purchases.`
  String get payment_error_receipt {
    return Intl.message(
      'There was a problem with your receipt. Please try restoring your purchases.',
      name: 'payment_error_receipt',
      desc: '',
      args: [],
    );
  }

  /// `Payment service could not be initialized. Please try again later.`
  String get payment_error_initialization {
    return Intl.message(
      'Payment service could not be initialized. Please try again later.',
      name: 'payment_error_initialization',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem with your account. Please try again.`
  String get payment_error_user_identifier {
    return Intl.message(
      'There was a problem with your account. Please try again.',
      name: 'payment_error_user_identifier',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load products. Please check your connection and try again.`
  String get payment_error_products {
    return Intl.message(
      'Unable to load products. Please check your connection and try again.',
      name: 'payment_error_products',
      desc: '',
      args: [],
    );
  }

  /// `Unable to restore purchases. Please try again later.`
  String get payment_error_restore {
    return Intl.message(
      'Unable to restore purchases. Please try again later.',
      name: 'payment_error_restore',
      desc: '',
      args: [],
    );
  }

  /// `A server error occurred. Please try again later.`
  String get payment_error_backend {
    return Intl.message(
      'A server error occurred. Please try again later.',
      name: 'payment_error_backend',
      desc: '',
      args: [],
    );
  }

  /// `There was a problem connecting to the store. Please try again later.`
  String get payment_error_store {
    return Intl.message(
      'There was a problem connecting to the store. Please try again later.',
      name: 'payment_error_store',
      desc: '',
      args: [],
    );
  }

  /// `An unexpected error occurred. Please try again later.`
  String get payment_error_unknown {
    return Intl.message(
      'An unexpected error occurred. Please try again later.',
      name: 'payment_error_unknown',
      desc: '',
      args: [],
    );
  }

  /// `Subscription restored successfully!`
  String get paywall_page_subscription_restored_message {
    return Intl.message(
      'Subscription restored successfully!',
      name: 'paywall_page_subscription_restored_message',
      desc: '',
      args: [],
    );
  }

  /// `No eligible purchases found to restore.`
  String get paywall_page_subscription_restored_message_no_subscriptions {
    return Intl.message(
      'No eligible purchases found to restore.',
      name: 'paywall_page_subscription_restored_message_no_subscriptions',
      desc: '',
      args: [],
    );
  }

  /// `Premium purchased successfully!`
  String get paywall_page_subscription_purchased_message {
    return Intl.message(
      'Premium purchased successfully!',
      name: 'paywall_page_subscription_purchased_message',
      desc: '',
      args: [],
    );
  }

  /// `Premium purchased successfully, but not synced. Please restart the app.`
  String get paywall_page_subscription_purchased_message_but_not_synced {
    return Intl.message(
      'Premium purchased successfully, but not synced. Please restart the app.',
      name: 'paywall_page_subscription_purchased_message_but_not_synced',
      desc: '',
      args: [],
    );
  }

  /// `Subscription restored successfully, but not synced. Please restart the app.`
  String get paywall_page_subscription_restored_message_but_not_synced {
    return Intl.message(
      'Subscription restored successfully, but not synced. Please restart the app.',
      name: 'paywall_page_subscription_restored_message_but_not_synced',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<FPaymentsStrings> {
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
  Future<FPaymentsStrings> load(Locale locale) => FPaymentsStrings.load(locale);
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
