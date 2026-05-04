import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_payments/domain/models/entitlements_response.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/models/customer_info_wrapper.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';

abstract class PaymentService {
  Stream<PaymentEvent> get paymentStream;

  Future<Either<PaymentError, void>> initialize({bool useTestStore = false});

  Future<Either<PaymentError, void>> setUserIdentifier(String userIdentifier);

  Future<Either<PaymentError, void>> clearUserIdentifier();

  Future<Either<PaymentError, List<StoreProduct>>> getProducts();

  Future<Either<PaymentError, void>> purchaseProduct(StoreProduct product);

  Future<Either<PaymentError, CustomerInfo>> restoreSubscription();

  Future<Either<PaymentError, bool>> isEligibleForIntroductoryPrice(StoreProduct product);

  Either<PaymentError, void> addCustomerInfoUpdateListener(void Function(CustomerInfo) onCustomerInfoUpdated);

  Either<PaymentError, void> removeCustomerInfoUpdateListener(void Function(CustomerInfo) onCustomerInfoUpdated);

  Future<Either<PaymentError, CustomerInfo>> getCustomerInfo();

  Future<Either<HttpError, EntitlementsResponse>> syncEntitlements();

  @protected
  void dispose();
}

enum PaymentEvent { premiumGranted, premiumRevoked }
