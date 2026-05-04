//@GeneratedMicroModule;DPaymentsPackageModule;package:d_payments/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/env/model/envs.dart' as _i937;
import 'package:d_payments/data/data_source/payment_data_source.dart' as _i944;
import 'package:d_payments/data/service/payment_service_impl.dart' as _i351;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DPaymentsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i944.PaymentDataSource>(
        () => _i944.PaymentDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i912.PaymentService>(
      () => _i351.PaymentServiceImpl(
        gh<_i937.Envs>(),
        gh<_i944.PaymentDataSource>(),
      ),
      dispose: (i) => i.dispose(),
    );
  }
}
