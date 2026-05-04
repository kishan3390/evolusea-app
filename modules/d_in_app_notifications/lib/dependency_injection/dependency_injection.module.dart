//@GeneratedMicroModule;DInAppNotificationsPackageModule;package:d_in_app_notifications/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:d_in_app_notifications/data/data_source/firestore_in_app_notifications_data_source.dart'
    as _i878;
import 'package:d_in_app_notifications/data/service/in_app_notifications_service_impl.dart'
    as _i92;
import 'package:d_in_app_notifications/domain/service/in_app_notifications_service.dart'
    as _i659;
import 'package:injectable/injectable.dart' as _i526;

class DInAppNotificationsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i878.FirestoreInAppNotificationsDataSource>(() =>
        _i878.FirestoreInAppNotificationsDataSource(
            gh<_i974.FirebaseFirestore>()));
    gh.factory<_i659.InAppNotificationsService>(() =>
        _i92.InAppNotificationsServiceImpl(
            gh<_i878.FirestoreInAppNotificationsDataSource>()));
  }
}
