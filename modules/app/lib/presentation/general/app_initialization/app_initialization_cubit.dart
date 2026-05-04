import 'package:app/presentation/general/app_initialization/app_initialization_state.dart';
import 'package:core/domain/general/service/app_initialization_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling.dart';
import 'package:core/utils/initializable.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:injectable/injectable.dart';

@singleton
class AppInitializationCubit extends DorCubit<AppInitializationState> with AsyncInitializableMixin {
  final AppInitializationService _initializationService;
  final PaymentService _paymentService;

  AppInitializationCubit(this._initializationService, this._paymentService)
    : super(const AppInitializationStateInitial());

  @visibleForTesting
  bool initializing = false;

  @override
  Future<void> init() async {
    if (state is AppInitializationStateInitialized || initializing) {
      return;
    }
    initializing = true;
    final Either<FirebaseError, void> result = await _initializationService.init();
    result.fold(
      (FirebaseError failure) => emit(AppInitializationStateError(failure)),
      (_) => emit(const AppInitializationStateInitialized()),
    );
    initializing = false;

    final Either<PaymentError, void> paymentResult = await _paymentService.initialize(useTestStore: false);
    paymentResult.fold(
      //We don't want to block the app initialization if the payment initialization fails
      //Logging error is handled by the payment service itself
      (PaymentError failure) => doNothing(),
      (_) {},
    );

    return super.init();
  }

  Future<void> activate() async {
    emit(const AppInitializationStateLoading());
    final Either<FirebaseError, void> result = await _initializationService.fetchAndActivate();
    result.fold(
      (FirebaseError failure) {
        emit(AppInitializationStateError(failure));
        return FlutterNativeSplash.remove();
      },
      (_) => emit(const AppInitializationStateActivated()),
    );
  }
}
