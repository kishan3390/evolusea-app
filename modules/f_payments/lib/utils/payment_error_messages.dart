import 'package:d_payments/utils/payment_errors.dart';
import 'package:f_payments/generated/l10n.dart';

/// Extension on PaymentError to get localized messages.
extension PaymentErrorLocalizationExtension on PaymentError {
  static final FPaymentsStrings _strings = FPaymentsStrings.current;

  /// Gets a localized user-friendly message for this error.
  String get message => switch (this) {
    PaymentPurchaseCancelledError() => _strings.payment_error_purchase_cancelled,
    PaymentPurchaseNotAllowedError() => _strings.payment_error_purchase_not_allowed,
    PaymentPurchaseInvalidError() => _strings.payment_error_purchase_invalid,
    PaymentProductNotAvailableForPurchaseError() => _strings.payment_error_product_not_available,
    PaymentProductAlreadyPurchasedError() => _strings.payment_error_product_already_purchased,
    PaymentPaymentPendingError() => _strings.payment_error_payment_pending,
    PaymentPurchaseBelongsToOtherUserError() => _strings.payment_error_purchase_belongs_to_other_user,
    PaymentPurchaseError() => _strings.payment_error_purchase_generic,
    PaymentNetworkError() => _strings.payment_error_network,
    PaymentReceiptError() => _strings.payment_error_receipt,
    PaymentInitializationError() => _strings.payment_error_initialization,
    PaymentUserIdentifierError() => _strings.payment_error_user_identifier,
    PaymentProductsError() => _strings.payment_error_products,
    PaymentRestoreError() => _strings.payment_error_restore,
    PaymentBackendError() => _strings.payment_error_backend,
    PaymentStoreError() => _strings.payment_error_store,
    PaymentUnknownError() => _strings.payment_error_unknown,
  };
}
