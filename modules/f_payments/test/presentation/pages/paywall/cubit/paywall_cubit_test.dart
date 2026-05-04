import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/extensions/string_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_payments/domain/models/entitlements_response.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_cubit.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_event.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';
import 'package:purchases_flutter/models/customer_info_wrapper.dart';
import 'package:purchases_flutter/errors.dart';

import 'paywall_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AnalyticsService,
  PaymentService,
  StoreProduct,
  CustomerInfo,
])
void main() {
  late AnalyticsService analyticsService;
  late PaymentService paymentService;
  late PaywallCubit cubit;
  late MockStoreProduct mockProduct1;
  late MockStoreProduct mockProduct2;
  late List<StoreProduct> testProducts;

  setUp(() {
    analyticsService = MockAnalyticsService();
    paymentService = MockPaymentService();
    cubit = PaywallCubit(analyticsService, paymentService);

    mockProduct1 = MockStoreProduct();
    mockProduct2 = MockStoreProduct();

    when(mockProduct1.identifier).thenReturn('product_1');
    when(mockProduct2.identifier).thenReturn('product_2');
    when(mockProduct1.subscriptionPeriod).thenReturn(null);

    testProducts = <StoreProduct>[mockProduct1, mockProduct2];
  });

  tearDown(() {
    cubit.close();
  });

  group('init', () {
    blocTest<PaywallCubit, PaywallState>(
      'should emit PaywallStateLoading then PaywallStateLoaded when getProducts succeeds',
      build: () => cubit,
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).thenAnswer((_) async {});
      },
      act: (PaywallCubit cubit) => cubit.init(sourceScreenName: 'test_screen'),
      expect: () => <PaywallState>[
        const PaywallStateLoading(),
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: false,
          isRestoreLoading: false,
        ),
      ],
      verify: (_) {
        verify(paymentService.getProducts()).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).called(1);
      },
    );

    blocTest<PaywallCubit, PaywallState>(
      'should emit PaywallStateLoading then PaywallStateError when getProducts fails',
      build: () => cubit,
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => const Failure<PaymentError, List<StoreProduct>>(
            PaymentProductsError(PurchasesErrorCode.unknownError),
          ),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).thenAnswer((_) async {});
      },
      act: (PaywallCubit cubit) => cubit.init(sourceScreenName: 'test_screen'),
      expect: () => <PaywallState>[
        const PaywallStateLoading(),
        const PaywallStateError(),
      ],
      verify: (_) {
        verify(paymentService.getProducts()).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).called(1);
      },
    );

    blocTest<PaywallCubit, PaywallState>(
      'should emit PaywallStateError when getProducts returns empty list',
      build: () => cubit,
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => const Success<PaymentError, List<StoreProduct>>(<StoreProduct>[]),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).thenAnswer((_) async {});
      },
      act: (PaywallCubit cubit) => cubit.init(sourceScreenName: 'test_screen'),
      expect: () => <PaywallState>[
        const PaywallStateLoading(),
        const PaywallStateError(),
      ],
      verify: (_) {
        verify(paymentService.getProducts()).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).called(1);
      },
    );
  });

  group('setSelectedProduct', () {
    blocTest<PaywallCubit, PaywallState>(
      'should emit PaywallStateLoaded with new selected product',
      build: () => cubit,
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        cubit.init(sourceScreenName: 'test_screen');
      },
      seed: () => PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      act: (PaywallCubit cubit) => cubit.setSelectedProduct(mockProduct2),
      expect: () => <PaywallState>[
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct2,
          isGoPremiumLoading: false,
          isRestoreLoading: false,
        ),
      ],
    );
  });

  group('purchaseSubscription', () {
    blocTest<PaywallCubit, PaywallState>(
      'should emit loading state then success presentation event when purchase succeeds',
      build: () => cubit,
      seed: () => PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      setUp: () {
        when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
          (_) async => const Success<PaymentError, void>(null),
        );

        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        when(paymentService.syncEntitlements()).thenAnswer(
          (_) async =>  Success<HttpError, EntitlementsResponse>(EntitlementsResponse(isPremium: true, id: '1')),
        );
        cubit.init(sourceScreenName: 'test_screen');
      },
      act: (PaywallCubit cubit) => cubit.purchaseSubscription(),
      expect: () => <PaywallState>[
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: true,
          isRestoreLoading: false,
        ),
      ],
      verify: (_) {
        verify(paymentService.purchaseProduct(mockProduct1)).called(1);
      },
    );

    test('should emit PaywallSubscriptionPurchased presentation event on success', () async {
      when(paymentService.getProducts()).thenAnswer(
        (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
      );
      when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
        (_) async => const Success<PaymentError, void>(null),
      );
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallPurchaseConfirmed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.planType:
                mockProduct1.subscriptionPeriod?.fromIso8601Duration ?? mockProduct1.identifier,
          },
        ),
      ).thenAnswer((_) async {});
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
          },
        ),
      ).thenAnswer((_) async {});

      when(paymentService.syncEntitlements()).thenAnswer(
        (_) async =>  Success<HttpError, EntitlementsResponse>(EntitlementsResponse(isPremium: true, id: '1')),
      );

      await cubit.init(sourceScreenName: 'test_screen');

      unawaited(
        expectLater(
          cubit.presentation,
          emits(isA<PaywallSubscriptionPurchased>()),
        ),
      );

      await cubit.purchaseSubscription();
    });

    blocTest<PaywallCubit, PaywallState>(
      'should emit error presentation event when purchase fails with non-cancelled error',
      build: () => cubit,
      seed: () => PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
          (_) async => const Failure<PaymentError, void>(
            PaymentPurchaseError(PurchasesErrorCode.unknownError),
          ),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseFailed,
            parameters: <String, Object>{},
          ),
        ).thenAnswer((_) async {});
        cubit.init(sourceScreenName: 'test_screen');
      },
      act: (PaywallCubit cubit) => cubit.purchaseSubscription(),
      expect: () => <PaywallState>[
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: true,
          isRestoreLoading: false,
        ),
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: false,
          isRestoreLoading: false,
        ),
      ],
      verify: (_) {
        verify(paymentService.purchaseProduct(mockProduct1)).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseFailed,
            parameters: <String, Object>{},
          ),
        ).called(1);
      },
    );

    test('should emit PaywallError presentation event on non-cancelled error', () async {
      when(paymentService.getProducts()).thenAnswer(
        (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
      );
      when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
        (_) async => const Failure<PaymentError, void>(
          PaymentPurchaseError(PurchasesErrorCode.unknownError),
        ),
      );
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
          },
        ),
      ).thenAnswer((_) async {});
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallPurchaseFailed,
        ),
      ).thenAnswer((_) async {});

      await cubit.init(sourceScreenName: 'test_screen');

      unawaited(
        expectLater(
          cubit.presentation,
          emits(isA<PaywallError>()),
        ),
      );

      await cubit.purchaseSubscription();
    });

    blocTest<PaywallCubit, PaywallState>(
      'should log cancelled event but not error when purchase is cancelled',
      build: () => cubit,
      seed: () => PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
          (_) async => const Failure<PaymentError, void>(
            PaymentPurchaseCancelledError(PurchasesErrorCode.purchaseCancelledError),
          ),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseCancelled,
          ),
        ).thenAnswer((_) async {});
        cubit.init(sourceScreenName: 'test_screen');
      },
      act: (PaywallCubit cubit) => cubit.purchaseSubscription(),
      expect: () => <PaywallState>[
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: true,
          isRestoreLoading: false,
        ),
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: false,
          isRestoreLoading: false,
        ),
      ],
      verify: (_) {
        verify(paymentService.purchaseProduct(mockProduct1)).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseCancelled,
            parameters: <String, Object>{},
          ),
        ).called(1);
        verifyNever(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseFailed,
            parameters: <String, Object>{},
          ),
        );
      },
    );

    blocTest<PaywallCubit, PaywallState>(
      'should not call purchaseProduct when selectedProduct is null',
      build: () => cubit,
      seed: () => const PaywallStateLoaded(
        products: <StoreProduct>[],
        selectedProduct: null,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => const Success<PaymentError, List<StoreProduct>>(<StoreProduct>[]),
        );
        when(paymentService.purchaseProduct(mockProduct1)).thenAnswer(
          (_) async => const Success<PaymentError, void>(null),
        );
        cubit.init(sourceScreenName: 'test_screen');
      },
      act: (PaywallCubit cubit) => cubit.purchaseSubscription(),
      expect: () => <PaywallState>[
        const PaywallStateLoaded(
          products: <StoreProduct>[],
          selectedProduct: null,
          isGoPremiumLoading: true,
          isRestoreLoading: false,
        ),
      ],
      verify: (_) {
        verifyNever(paymentService.purchaseProduct(mockProduct1));
      },
    );
  });

  group('restoreSubscription', () {
    blocTest<PaywallCubit, PaywallState>(
      'should emit loading state then success when restore succeeds with active subscriptions',
      build: () => cubit,
      seed: () => PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
      setUp: () {
        when(paymentService.getProducts()).thenAnswer(
          (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
        );
        final MockCustomerInfo mockCustomerInfo = MockCustomerInfo();
        when(mockCustomerInfo.activeSubscriptions).thenReturn(<String>['subscription_1']);
        when(paymentService.restoreSubscription()).thenAnswer(
          (_) async => Success<PaymentError, CustomerInfo>(mockCustomerInfo),
        );
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseRestored,
            parameters: <String, Object>{},
          ),
        ).thenAnswer((_) async {});
        when(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
            },
          ),
        ).thenAnswer((_) async {});

        when(paymentService.syncEntitlements()).thenAnswer(
          (_) async =>  Success<HttpError, EntitlementsResponse>(EntitlementsResponse(isPremium: true, id: '1')),
        );
        cubit.init(sourceScreenName: 'test_screen');
      },
      act: (PaywallCubit cubit) => cubit.restoreSubscription(),
      expect: () => <PaywallState>[
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: false,
          isRestoreLoading: true,
        ),
      ],
      verify: (_) {
        verify(paymentService.restoreSubscription()).called(1);
        verify(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.paywallPurchaseRestored,
            parameters: <String, Object>{},
          ),
        ).called(1);
      },
    );
  });

  test('should emit PaywallSubscriptionRestored presentation event when restore succeeds with subscriptions', () async {
    when(paymentService.getProducts()).thenAnswer(
      (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
    );
    final MockCustomerInfo mockCustomerInfo = MockCustomerInfo();
    when(mockCustomerInfo.activeSubscriptions).thenReturn(<String>['subscription_1']);
    when(paymentService.restoreSubscription()).thenAnswer(
      (_) async => Success<PaymentError, CustomerInfo>(mockCustomerInfo),
    );
    when(
      analyticsService.logEvent(
        event: AnalyticsEventTypes.paywallPurchaseRestored,
        parameters: <String, Object>{},
      ),
    ).thenAnswer((_) async {});
    when(
      analyticsService.logEvent(
        event: AnalyticsEventTypes.paywallViewed,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
        },
      ),
    ).thenAnswer((_) async {});

    when(paymentService.syncEntitlements()).thenAnswer(
      (_) async =>  Success<HttpError, EntitlementsResponse>(EntitlementsResponse(isPremium: true, id: '1')),
    );
    await cubit.init(sourceScreenName: 'test_screen');

    unawaited(
      expectLater(
        cubit.presentation,
        emits(isA<PaywallSubscriptionRestored>()),
      ),
    );

    await cubit.restoreSubscription();
  });

  blocTest<PaywallCubit, PaywallState>(
    'should emit no subscriptions message when restore succeeds without active subscriptions',
    build: () => cubit,
    seed: () => PaywallStateLoaded(
      products: testProducts,
      selectedProduct: mockProduct1,
      isGoPremiumLoading: false,
      isRestoreLoading: false,
    ),
    setUp: () {
      when(paymentService.getProducts()).thenAnswer(
        (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
      );
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
          },
        ),
      ).thenAnswer((_) async {});
      final MockCustomerInfo mockCustomerInfo = MockCustomerInfo();
      when(mockCustomerInfo.activeSubscriptions).thenReturn(<String>[]);
      when(paymentService.restoreSubscription()).thenAnswer(
        (_) async => Success<PaymentError, CustomerInfo>(mockCustomerInfo),
      );
      cubit.init(sourceScreenName: 'test_screen');
    },
    act: (PaywallCubit cubit) => cubit.restoreSubscription(),
    expect: () => <PaywallState>[
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: true,
      ),
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
    ],
    verify: (_) {
      verify(paymentService.restoreSubscription()).called(1);
      verifyNever(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallPurchaseRestored,
          parameters: <String, Object>{},
        ),
      );
    },
  );

  test(
    'should emit PaywallSubscriptionRestoredNoSubscriptions presentation event when no subscriptions found',
    () async {
      final MockCustomerInfo mockCustomerInfo = MockCustomerInfo();
      when(mockCustomerInfo.activeSubscriptions).thenReturn(<String>[]);
      when(paymentService.restoreSubscription()).thenAnswer(
        (_) async => Success<PaymentError, CustomerInfo>(mockCustomerInfo),
      );

      cubit.emit(
        PaywallStateLoaded(
          products: testProducts,
          selectedProduct: mockProduct1,
          isGoPremiumLoading: false,
          isRestoreLoading: false,
        ),
      );

      expect(cubit.presentation, emits(isA<PaywallSubscriptionRestoredNoSubscriptions>()));
      await cubit.restoreSubscription();
    },
  );

  blocTest<PaywallCubit, PaywallState>(
    'should emit error presentation event when restore fails with non-cancelled error',
    build: () => cubit,
    seed: () => PaywallStateLoaded(
      products: testProducts,
      selectedProduct: mockProduct1,
      isGoPremiumLoading: false,
      isRestoreLoading: false,
    ),
    setUp: () {
      when(paymentService.getProducts()).thenAnswer(
        (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
      );
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
          },
        ),
      ).thenAnswer((_) async {});
      when(paymentService.restoreSubscription()).thenAnswer(
        (_) async => const Failure<PaymentError, CustomerInfo>(
          PaymentRestoreError(PurchasesErrorCode.unknownError),
        ),
      );
      cubit.init(sourceScreenName: 'test_screen');
    },
    act: (PaywallCubit cubit) => cubit.restoreSubscription(),
    expect: () => <PaywallState>[
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: true,
      ),
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
    ],
    verify: (_) {
      verify(paymentService.restoreSubscription()).called(1);
    },
  );

  blocTest<PaywallCubit, PaywallState>(
    'should not emit error when restore fails with cancelled error',
    build: () => cubit,
    seed: () => PaywallStateLoaded(
      products: testProducts,
      selectedProduct: mockProduct1,
      isGoPremiumLoading: false,
      isRestoreLoading: false,
    ),
    setUp: () {
      when(paymentService.getProducts()).thenAnswer(
        (_) async => Success<PaymentError, List<StoreProduct>>(testProducts),
      );
      when(
        analyticsService.logEvent(
          event: AnalyticsEventTypes.paywallViewed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.sourceScreen: 'test_screen',
          },
        ),
      ).thenAnswer((_) async {});
      when(paymentService.restoreSubscription()).thenAnswer(
        (_) async => const Failure<PaymentError, CustomerInfo>(
          PaymentPurchaseCancelledError(PurchasesErrorCode.purchaseCancelledError),
        ),
      );
      cubit.init(sourceScreenName: 'test_screen');
    },
    act: (PaywallCubit cubit) => cubit.restoreSubscription(),
    expect: () => <PaywallState>[
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: true,
      ),
      PaywallStateLoaded(
        products: testProducts,
        selectedProduct: mockProduct1,
        isGoPremiumLoading: false,
        isRestoreLoading: false,
      ),
    ],
    verify: (_) {
      verify(paymentService.restoreSubscription()).called(1);
    },
  );
}
