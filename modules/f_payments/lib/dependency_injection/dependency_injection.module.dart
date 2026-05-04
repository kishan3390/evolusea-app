//@GeneratedMicroModule;FPaymentsPackageModule;package:f_payments/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_cubit.dart'
    as _i1002;
import 'package:injectable/injectable.dart' as _i526;

class FPaymentsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i1002.PaywallCubit>(() => _i1002.PaywallCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i912.PaymentService>(),
        ));
  }
}
