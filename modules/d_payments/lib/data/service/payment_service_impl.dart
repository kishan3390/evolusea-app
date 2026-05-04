import 'dart:async';
import 'dart:io';

import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:d_payments/data/models/entitlements_response_dto.dart';
import 'package:d_payments/domain/models/entitlements_response.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:d_payments/utils/payments_error_handler.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:core/domain/env/model/envs.dart';
import 'package:core/utils/get_environment.dart';
import 'package:core/utils/staging_environment.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:d_payments/data/data_source/payment_data_source.dart';

@LazySingleton(as: PaymentService)
class PaymentServiceImpl implements PaymentService {
  final Envs _envs;
  final PaymentDataSource _paymentDataSource;

  PaymentServiceImpl(this._envs, this._paymentDataSource);

  final StreamController<PaymentEvent> _streamController = StreamController<PaymentEvent>.broadcast();

  @override
  Stream<PaymentEvent> get paymentStream => _streamController.stream;

  @override
  Future<Either<PaymentError, void>> initialize({bool useTestStore = false}) async {
    try {
      if (await Purchases.isConfigured) return const Success<PaymentError, void>(null);
      Fimber.i('Initializing RevenueCat');

      final String currentEnvironment = getEnvironment();

      if (kDebugMode ||
          currentEnvironment == Environment.dev ||
          currentEnvironment == Environment.test ||
          currentEnvironment == StagingEnvironment.staging) {
        await Purchases.setLogLevel(LogLevel.debug);
      } else {
        await Purchases.setLogLevel(LogLevel.info);
      }

      PurchasesConfiguration configuration;

      if (Platform.isAndroid) {
        configuration = PurchasesConfiguration(
          useTestStore ? _envs.purchasesTestStoreApiKey : _envs.purchasesAndroidApiKey,
        );
      } else if (Platform.isIOS) {
        configuration = PurchasesConfiguration(
          useTestStore ? _envs.purchasesTestStoreApiKey : _envs.purchasesIosApiKey,
        );
      } else {
        throw UnsupportedError('Unsupported platform');
      }

      await Purchases.configure(configuration);
      Fimber.i('RevenueCat initialized');
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentInitializationError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, void>> setUserIdentifier(String userIdentifier) async {
    try {
      Fimber.i('Setting user identifier: $userIdentifier');
      await Purchases.logIn(userIdentifier);
      Fimber.i('User identifier set: $userIdentifier');
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentUserIdentifierError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, void>> clearUserIdentifier() async {
    try {
      if (!await Purchases.isAnonymous) {
        Fimber.i('Clearing user identifier');
        await Purchases.logOut();
        Fimber.i('User identifier cleared');
      }
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentUserIdentifierError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, List<StoreProduct>>> getProducts() async {
    try {
      final Offerings offerings = await Purchases.getOfferings();
      final List<StoreProduct> products =
          offerings.current?.availablePackages
              .map(
                (Package package) => package.storeProduct,
              )
              .toList() ??
          <StoreProduct>[];
      return Success<PaymentError, List<StoreProduct>>(products);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, List<StoreProduct>>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, List<StoreProduct>>(PaymentProductsError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, void>> purchaseProduct(StoreProduct product) async {
    try {
      Fimber.i('Purchasing product: ${product.identifier}');
      await Purchases.purchase(
        PurchaseParams.storeProduct(
          product,
        ),
      );
      Fimber.i('Product purchased: ${product.identifier}');
      _streamController.add(PaymentEvent.premiumGranted);
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentPurchaseError(PurchasesErrorCode.unknownError));
    }
  }

  Future<Either<PaymentError, bool>> isEligibleForIntroductoryPrice(StoreProduct product) async {
    try {
      final Map<String, IntroEligibility> eligibility = await Purchases.checkTrialOrIntroductoryPriceEligibility(
        <String>[
          product.identifier,
        ],
      );
      final IntroEligibility? introEligibility = eligibility[product.identifier];

      final bool isEligible = introEligibility?.status == IntroEligibilityStatus.introEligibilityStatusEligible;

      return Success<PaymentError, bool>(isEligible);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, bool>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, bool>(PaymentUnknownError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, CustomerInfo>> restoreSubscription() async {
    try {
      Fimber.i('Restoring subscriptions');
      final CustomerInfo customerInfo = await Purchases.restorePurchases();
      return Success<PaymentError, CustomerInfo>(customerInfo);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, CustomerInfo>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, CustomerInfo>(PaymentRestoreError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Either<PaymentError, void> addCustomerInfoUpdateListener(void Function(CustomerInfo) onCustomerInfoUpdated) {
    try {
      Purchases.addCustomerInfoUpdateListener(onCustomerInfoUpdated);
      Fimber.i('Customer info update listener added');
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentUnknownError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Either<PaymentError, void> removeCustomerInfoUpdateListener(void Function(CustomerInfo) onCustomerInfoUpdated) {
    try {
      Purchases.removeCustomerInfoUpdateListener(onCustomerInfoUpdated);
      Fimber.i('Customer info update listener removed');
      return const Success<PaymentError, void>(null);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, void>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, void>(PaymentUnknownError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<PaymentError, CustomerInfo>> getCustomerInfo() async {
    try {
      final CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      return Success<PaymentError, CustomerInfo>(customerInfo);
    } on PlatformException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<PaymentError, CustomerInfo>(e.handlePaymentException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return const Failure<PaymentError, CustomerInfo>(PaymentUnknownError(PurchasesErrorCode.unknownError));
    }
  }

  @override
  Future<Either<HttpError, EntitlementsResponse>> syncEntitlements() async {
    try {
      final EntitlementsResponseDto entitlementsResponseDto = await _paymentDataSource.syncEntitlements();
      if (entitlementsResponseDto.isPremium) {
        _streamController.add(PaymentEvent.premiumGranted);
      } else {
        _streamController.add(PaymentEvent.premiumRevoked);
      }
      return Success<HttpError, EntitlementsResponse>(entitlementsResponseDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, EntitlementsResponse>(e.handleException);
    }
  }

  @override
  @disposeMethod
  void dispose() => _streamController.close();
}
