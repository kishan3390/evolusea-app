import 'package:core/utils/error_handling/generic_error.dart';
import 'package:purchases_flutter/errors.dart';

sealed class PaymentError extends GenericError {
  final PurchasesErrorCode errorCode;
  const PaymentError(this.errorCode);
}

class PaymentInitializationError extends PaymentError {
  const PaymentInitializationError(super.errorCode);
}

class PaymentPurchaseNotAllowedError extends PaymentError {
  const PaymentPurchaseNotAllowedError(super.errorCode);
}

class PaymentPurchaseInvalidError extends PaymentError {
  const PaymentPurchaseInvalidError(super.errorCode);
}

class PaymentProductNotAvailableForPurchaseError extends PaymentError {
  const PaymentProductNotAvailableForPurchaseError(super.errorCode);
}

class PaymentProductAlreadyPurchasedError extends PaymentError {
  const PaymentProductAlreadyPurchasedError(super.errorCode);
}

class PaymentPaymentPendingError extends PaymentError {
  const PaymentPaymentPendingError(super.errorCode);
}

class PaymentPurchaseBelongsToOtherUserError extends PaymentError {
  const PaymentPurchaseBelongsToOtherUserError(super.errorCode);
}

class PaymentPurchaseCancelledError extends PaymentError {
  const PaymentPurchaseCancelledError(super.errorCode);
}

class PaymentPurchaseError extends PaymentError {
  const PaymentPurchaseError(super.errorCode);
}

class PaymentUserIdentifierError extends PaymentError {
  const PaymentUserIdentifierError(super.errorCode);
}

class PaymentProductsError extends PaymentError {
  const PaymentProductsError(super.errorCode);
}

class PaymentRestoreError extends PaymentError {
  const PaymentRestoreError(super.errorCode);
}

class PaymentNetworkError extends PaymentError {
  const PaymentNetworkError(super.errorCode);
}

class PaymentReceiptError extends PaymentError {
  const PaymentReceiptError(super.errorCode);
}

class PaymentBackendError extends PaymentError {
  const PaymentBackendError(super.errorCode);
}

class PaymentStoreError extends PaymentError {
  const PaymentStoreError(super.errorCode);
}

class PaymentUnknownError extends PaymentError {
  const PaymentUnknownError(super.errorCode);
}
