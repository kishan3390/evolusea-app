import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/extensions/string_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_payments/domain/models/entitlements_response.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_event.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_state.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';
import 'package:purchases_flutter/models/customer_info_wrapper.dart';

@injectable
class PaywallCubit extends DorCubit<PaywallState> with BlocPresentationMixin<PaywallState, PaywallPresentationEvent> {
  final AnalyticsService _analyticsService;
  final PaymentService _paymentService;

  PaywallCubit(this._analyticsService, this._paymentService) : super(const PaywallStateLoading());

  @visibleForTesting
  bool initialized = false;

  StoreProduct? _selectedProduct;

  List<StoreProduct> _products = <StoreProduct>[];

  void setSelectedProduct(StoreProduct? product) {
    _selectedProduct = product;
    emit(
      PaywallStateLoaded(
        products: _products,
        selectedProduct: _selectedProduct,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
    );
  }

  Future<void> init({required String sourceScreenName}) async {
    emit(const PaywallStateLoading());
    if (!initialized) {
      unawaited(
        _analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: sourceScreenName,
          },
        ),
      );
    }
    final Either<PaymentError, List<StoreProduct>> result = await _paymentService.getProducts();
    result.fold(
      (PaymentError error) => emit(const PaywallStateError()),
      (List<StoreProduct> products) {
        if (products.isEmpty) {
          emit(const PaywallStateError());
          return;
        }
        _products = products;
        _selectedProduct = products.first;
        emit(
          PaywallStateLoaded(
            products: _products,
            selectedProduct: _selectedProduct,
            isGoPremiumLoading: false,
            isRestoreLoading: false,
          ),
        );
      },
    );
    initialized = true;
  }

  Future<void> purchaseSubscription() async {
    emit(
      PaywallStateLoaded(
        products: _products,
        selectedProduct: _selectedProduct,
        isGoPremiumLoading: true,
        isRestoreLoading: false,
      ),
    );
    if (_selectedProduct == null) {
      return;
    }
    final Either<PaymentError, void> result = await _paymentService.purchaseProduct(_selectedProduct!);
    await result.fold(
      (PaymentError error) {
        if (isClosed) {
          return;
        }
        emit(
          PaywallStateLoaded(
            products: _products,
            selectedProduct: _selectedProduct,
            isGoPremiumLoading: false,
            isRestoreLoading: false,
          ),
        );
        if (error is PaymentPurchaseCancelledError) {
          unawaited(
            _analyticsService.logEvent(event: AnalyticsEventTypes.paywallPurchaseCancelled),
          );
          return;
        }
        unawaited(
          _analyticsService.logEvent(event: AnalyticsEventTypes.paywallPurchaseFailed),
        );
        emitPresentation(PaywallError(error));
      },
      (_) async {
        if (isClosed) {
          return;
        }
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseConfirmed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.planType:
                  _selectedProduct!.subscriptionPeriod?.fromIso8601Duration ?? _selectedProduct!.identifier,
            },
          ),
        );
        final Either<HttpError, EntitlementsResponse> result = await _paymentService.syncEntitlements();
        result.fold(
          (HttpError error) => emitPresentation(
            const PaywallSubscriptionPurchasedButNotSynced(),
          ),
          (EntitlementsResponse entitlementsResponse) => emitPresentation(const PaywallSubscriptionPurchased()),
        );
      },
    );
  }

  Future<void> restoreSubscription() async {
    emit(
      PaywallStateLoaded(
        products: _products,
        selectedProduct: _selectedProduct,
        isGoPremiumLoading: false,
        isRestoreLoading: true,
      ),
    );
    final Either<PaymentError, CustomerInfo> result = await _paymentService.restoreSubscription();
    await result.fold(
      (PaymentError error) {
        if (isClosed) {
          return;
        }
        emit(
          PaywallStateLoaded(
            products: _products,
            selectedProduct: _selectedProduct,
            isGoPremiumLoading: false,
            isRestoreLoading: false,
          ),
        );
        if (error is PaymentPurchaseCancelledError) {
          return;
        }
        emitPresentation(PaywallError(error));
      },
      (CustomerInfo customerInfo) async {
        if (isClosed) {
          return;
        }
        if (customerInfo.activeSubscriptions.isEmpty) {
          emitPresentation(const PaywallSubscriptionRestoredNoSubscriptions());
          emit(
            PaywallStateLoaded(
              products: _products,
              selectedProduct: _selectedProduct,
              isGoPremiumLoading: false,
              isRestoreLoading: false,
            ),
          );
          return;
        }
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseRestored,
          ),
        );

        final Either<HttpError, EntitlementsResponse> result = await _paymentService.syncEntitlements();
        result.fold(
          (HttpError error) => emitPresentation(const PaywallSubscriptionRestoredButNotSynced()),
          (EntitlementsResponse entitlementsResponse) => emitPresentation(const PaywallSubscriptionRestored()),
        );
      },
    );
  }
}
