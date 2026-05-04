//@GeneratedMicroModule;FNotificationsPackageModule;package:f_notifications/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart'
    as _i546;
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart'
    as _i1030;
import 'package:d_in_app_notifications/domain/service/in_app_notifications_service.dart'
    as _i659;
import 'package:f_notifications/presentation/page/notifications_center/cubit/notifications_center_bloc.dart'
    as _i734;
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_cubit.dart'
    as _i846;
import 'package:injectable/injectable.dart' as _i526;

class FNotificationsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i734.NotificationsCenterBloc>(() =>
        _i734.NotificationsCenterBloc(gh<_i659.InAppNotificationsService>()));
    gh.singleton<_i846.PushNotificationsHandlerCubit>(
        () => _i846.PushNotificationsHandlerCubit(
              gh<_i1030.PushNotificationsService>(),
              gh<_i546.TokenStorageService>(),
            ));
  }
}
