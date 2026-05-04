//@GeneratedMicroModule;DFirebaseNotificationsPackageModule;package:d_firebase_notifications/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_notifications/data/data_source/firebase_cloud_messaging_data_source.dart'
    as _i208;
import 'package:d_firebase_notifications/data/data_source/local_notifications_data_source.dart'
    as _i743;
import 'package:d_firebase_notifications/data/data_source/push_notifications_api_data_source.dart'
    as _i859;
import 'package:d_firebase_notifications/data/data_source/push_notifications_dispatcher.dart'
    as _i883;
import 'package:d_firebase_notifications/data/service/push_notifications_service_impl.dart'
    as _i652;
import 'package:d_firebase_notifications/dependency_injection/modules/firebase_messaging_module.dart'
    as _i959;
import 'package:d_firebase_notifications/dependency_injection/modules/flutter_local_notifications_module.dart'
    as _i459;
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart'
    as _i1030;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    as _i163;
import 'package:injectable/injectable.dart' as _i526;

const String _dev = 'dev';
const String _staging = 'staging';
const String _prod = 'prod';

class DFirebaseNotificationsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final firebaseMessagingModule = _$FirebaseMessagingModule();
    final flutterLocalNotificationsInjectable =
        _$FlutterLocalNotificationsInjectable();
    gh.lazySingleton<_i883.PushNotificationsDispatcher>(
      () => _i883.PushNotificationsDispatcher(),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i859.PushNotificationsApiDataSource>(
        () => _i859.PushNotificationsApiDataSource(gh<_i361.Dio>()));
    gh.factory<_i892.FirebaseMessaging>(
      () => firebaseMessagingModule.firebaseMessaging,
      registerFor: {
        _dev,
        _staging,
        _prod,
      },
    );
    gh.lazySingleton<_i163.FlutterLocalNotificationsPlugin>(
      () => flutterLocalNotificationsInjectable.flutterLocalNotifications,
      registerFor: {
        _dev,
        _staging,
        _prod,
      },
    );
    gh.singleton<_i208.FirebaseCloudMessagingDataSource>(
      () =>
          _i208.FirebaseCloudMessagingDataSource(gh<_i892.FirebaseMessaging>()),
      registerFor: {
        _prod,
        _staging,
        _dev,
      },
    );
    gh.factory<_i743.LocalNotificationsDataSource>(
        () => _i743.LocalNotificationsDataSource(
              gh<_i163.FlutterLocalNotificationsPlugin>(),
              gh<_i883.PushNotificationsDispatcher>(),
            ));
    gh.singleton<_i1030.PushNotificationsService>(
        () => _i652.PushNotificationsServiceImpl(
              gh<_i883.PushNotificationsDispatcher>(),
              gh<_i859.PushNotificationsApiDataSource>(),
              gh<_i208.FirebaseCloudMessagingDataSource>(),
              gh<_i743.LocalNotificationsDataSource>(),
            ));
  }
}

class _$FirebaseMessagingModule extends _i959.FirebaseMessagingModule {}

class _$FlutterLocalNotificationsInjectable
    extends _i459.FlutterLocalNotificationsInjectable {}
