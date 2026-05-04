//@GeneratedMicroModule;DFirebaseAnalyticsPackageModule;package:d_firebase_analytics/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/data/data_sink/firebase_analytics_data_sink.dart'
    as _i48;
import 'package:d_firebase_analytics/data/service/analytics_service_impl.dart'
    as _i322;
import 'package:d_firebase_analytics/dependency_injection/modules/firebase_analytics_module.dart'
    as _i1053;
import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:firebase_analytics/firebase_analytics.dart' as _i398;
import 'package:injectable/injectable.dart' as _i526;

class DFirebaseAnalyticsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final firebaseAnalyticsModule = _$FirebaseAnalyticsModule();
    gh.lazySingleton<_i398.FirebaseAnalytics>(
        () => firebaseAnalyticsModule.firebaseAnalytics);
    gh.lazySingleton<_i48.FirebaseAnalyticsDataSink>(
        () => _i48.FirebaseAnalyticsDataSink(gh<_i398.FirebaseAnalytics>()));
    gh.lazySingleton<_i45.AnalyticsService>(
        () => _i322.AnalyticsServiceImpl(gh<_i48.FirebaseAnalyticsDataSink>()));
  }
}

class _$FirebaseAnalyticsModule extends _i1053.FirebaseAnalyticsModule {}
