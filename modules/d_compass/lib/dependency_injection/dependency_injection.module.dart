//@GeneratedMicroModule;DCompassPackageModule;package:d_compass/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_compass/data/data_source/chat_api_data_source.dart' as _i787;
import 'package:d_compass/data/service/chat_service_impl.dart' as _i327;
import 'package:d_compass/domain/service/chat_service.dart' as _i1016;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DCompassPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i787.ChatApiDataSource>(
        () => _i787.ChatApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i1016.ChatService>(
        () => _i327.ChatServiceImpl(gh<_i787.ChatApiDataSource>()));
  }
}
