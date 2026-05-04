import 'dart:async';

import 'package:app/presentation/general/app_initialization/app_initialization_cubit.dart';
import 'package:app/presentation/general/app_initialization/app_initialization_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/general/service/app_initialization_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'app_initialization_cubit_test.mocks.dart';

@GenerateMocks(<Type>[AppInitializationService, PaymentService])
void main() {
  late AppInitializationService appInitializationService;
  late PaymentService paymentService;

  late AppInitializationCubit cubit;

  setUp(() {
    appInitializationService = MockAppInitializationService();
    paymentService = MockPaymentService();

    cubit = AppInitializationCubit(appInitializationService, paymentService);

    when(appInitializationService.init()).thenAnswer((_) async => const Success<FirebaseError, void>(null));

    when(paymentService.initialize(useTestStore: false)).thenAnswer((_) async => const Success<PaymentError, void>(null));
  });

  test('has initial state', () {
    expect(cubit.state, const AppInitializationStateInitial());
  });

  group('init', () {
    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits nothing when current state is AppInitializationStateInitialized',
      setUp: () async {
        await cubit.init();
      },
      build: () => cubit,
      expect: () => const <AppInitializationState>[],
    );

    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits nothing when initializing is true',
      build: () => cubit,
      setUp: () {
        cubit.initializing = true;
      },
      expect: () => const <AppInitializationState>[],
    );

    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits nothing when initializing is true',
      build: () => cubit,
      setUp: () {
        cubit.initializing = true;
      },
      expect: () => const <AppInitializationState>[],
    );

    test('sets initializing to true when init is called', () {
      final Completer<Either<FirebaseError, void>> completer = Completer<Either<FirebaseError, void>>();
      when(appInitializationService.init()).thenAnswer((_) => completer.future);

      cubit.init();
      expect(cubit.initializing, isTrue);
      completer.complete(const Success<FirebaseError, void>(null));
    });

    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits AppInitializationStateInitialized when initialization is successful',
      build: () => cubit,
      act: (_) => cubit.init(),
      expect: () => const <AppInitializationState>[AppInitializationStateInitialized()],
    );

    test('sets initializing to false when initialization is successful', () async {
      await cubit.init();
      expect(cubit.initializing, isFalse);
    });
  });

  group('activate', () {
    const FirebaseError failure = FirebaseError();
    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits AppInitializationStateLoading and AppInitializationStateActivated when fetching is successful',
      setUp: () {
        when(
          appInitializationService.fetchAndActivate(),
        ).thenAnswer((_) => Future<Either<FirebaseError, void>>.value(const Success<FirebaseError, void>(null)));
      },
      build: () => cubit,
      act: (_) => cubit.activate(),
      expect: () => const <AppInitializationState>[AppInitializationStateLoading(), AppInitializationStateActivated()],
    );

    blocTest<AppInitializationCubit, AppInitializationState>(
      'emits AppInitializationStateLoading and AppInitializationStateError when fetching fails',
      setUp: () {
        when(
          appInitializationService.fetchAndActivate(),
        ).thenAnswer(
          (_) => Future<Either<FirebaseError, void>>.value(
            const Failure<FirebaseError, void>(failure),
          ),
        );
      },
      build: () => cubit,
      act: (_) => cubit.activate(),
      expect: () => <AppInitializationState>[
        const AppInitializationStateLoading(),
        const AppInitializationStateError(failure),
      ],
    );
  });
}
