import 'package:d_payments/utils/payment_errors.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/errors.dart';

extension PaymentErrorHandlerExtension on PlatformException {
  PaymentError get handlePaymentException => _handlePaymentException(this);
}

PaymentError _handlePaymentException(PlatformException exception) {
  final PurchasesErrorCode errorCode = PurchasesErrorHelper.getErrorCode(exception);

  switch (errorCode) {
    // Purchase-related errors - user cancelled, not allowed, invalid, etc.
    case PurchasesErrorCode.purchaseCancelledError:
      return PaymentPurchaseCancelledError(errorCode);
    case PurchasesErrorCode.purchaseNotAllowedError:
      return PaymentPurchaseNotAllowedError(errorCode);
    case PurchasesErrorCode.purchaseInvalidError:
      return PaymentPurchaseInvalidError(errorCode);
    case PurchasesErrorCode.productNotAvailableForPurchaseError:
      return PaymentProductNotAvailableForPurchaseError(errorCode);
    case PurchasesErrorCode.productAlreadyPurchasedError:
      return PaymentProductAlreadyPurchasedError(errorCode);
    case PurchasesErrorCode.paymentPendingError:
      return PaymentPaymentPendingError(errorCode);
    case PurchasesErrorCode.purchaseBelongsToOtherUser:
      return PaymentPurchaseBelongsToOtherUserError(errorCode);

    // Network and connection errors
    case PurchasesErrorCode.networkError:
    case PurchasesErrorCode.offlineConnectionError:
    case PurchasesErrorCode.apiEndpointBlocked:
      return PaymentNetworkError(errorCode);

    // Receipt-related errors
    case PurchasesErrorCode.receiptAlreadyInUseError:
    case PurchasesErrorCode.invalidReceiptError:
    case PurchasesErrorCode.missingReceiptFileError:
    case PurchasesErrorCode.receiptInUseByOtherSubscriberError:
      return PaymentReceiptError(errorCode);

    // Configuration and initialization errors
    case PurchasesErrorCode.configurationError:
    case PurchasesErrorCode.invalidCredentialsError:
    case PurchasesErrorCode.invalidAppleSubscriptionKeyError:
      return PaymentInitializationError(errorCode);

    // User identifier errors
    case PurchasesErrorCode.invalidAppUserIdError:
    case PurchasesErrorCode.logOutWithAnonymousUserError:
      return PaymentUserIdentifierError(errorCode);

    // Product-related errors
    case PurchasesErrorCode.productRequestTimeout:
    case PurchasesErrorCode.productDiscountMissingIdentifierError:
    case PurchasesErrorCode.productDiscountMissingSubscriptionGroupIdentifierError:
      return PaymentProductsError(errorCode);

    // Backend errors
    case PurchasesErrorCode.unexpectedBackendResponseError:
    case PurchasesErrorCode.unknownBackendError:
    case PurchasesErrorCode.signatureVerificationFailed:
      return PaymentBackendError(errorCode);

    // Store-related errors
    case PurchasesErrorCode.storeProblemError:
    case PurchasesErrorCode.insufficientPermissionsError:
      return PaymentStoreError(errorCode);

    // Unknown and other errors - return generic PaymentError
    case PurchasesErrorCode.unknownError:
    case PurchasesErrorCode.unknownNonNativeError:
    case PurchasesErrorCode.operationAlreadyInProgressError:
    case PurchasesErrorCode.ineligibleError:
    case PurchasesErrorCode.invalidSubscriberAttributesError:
    case PurchasesErrorCode.emptySubscriberAttributesError:
    case PurchasesErrorCode.customerInfoError:
    case PurchasesErrorCode.systemInfoError:
    case PurchasesErrorCode.beginRefundRequestError:
    case PurchasesErrorCode.invalidPromotionalOfferError:
    case PurchasesErrorCode.featureNotAvailableInCustomEntitlementsComputationMode:
    case PurchasesErrorCode.featureNotSupportedWithStoreKit1:
    case PurchasesErrorCode.invalidWebPurchaseToken:
    case PurchasesErrorCode.expiredWebPurchaseToken:
    case PurchasesErrorCode.testStoreSimulatedPurchaseError:
    case PurchasesErrorCode.unsupportedError:
      return PaymentUnknownError(errorCode);
  }
}
