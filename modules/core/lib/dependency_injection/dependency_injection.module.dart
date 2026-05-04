//@GeneratedMicroModule;CorePackageModule;package:core/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:core/data/general/data_source/firebase_remote_config_data_source.dart'
    as _i454;
import 'package:core/data/general/service/app_info_service_impl.dart' as _i414;
import 'package:core/data/general/service/app_initialization_service_impl.dart'
    as _i52;
import 'package:core/data/general/service/app_language_service_impl.dart'
    as _i921;
import 'package:core/data/general/service/clipboard_service_impl.dart' as _i884;
import 'package:core/data/general/service/feature_flags_service_impl.dart'
    as _i64;
import 'package:core/data/general/service/remote_config_service_impl.dart'
    as _i211;
import 'package:core/data/general/service/theme_service_impl.dart' as _i268;
import 'package:core/dependency_injection/modules/dio_module.dart' as _i295;
import 'package:core/dependency_injection/modules/envs_module.dart' as _i815;
import 'package:core/dependency_injection/modules/firebase_remote_config_module.dart'
    as _i43;
import 'package:core/dependency_injection/modules/firestore_module.dart'
    as _i406;
import 'package:core/dependency_injection/modules/flutter_secure_storage_module.dart'
    as _i322;
import 'package:core/dependency_injection/modules/package_info_module.dart'
    as _i288;
import 'package:core/dependency_injection/modules/shared_preferences_module.dart'
    as _i458;
import 'package:core/domain/env/model/envs.dart' as _i937;
import 'package:core/domain/general/service/app_info_service.dart' as _i888;
import 'package:core/domain/general/service/app_initialization_service.dart'
    as _i481;
import 'package:core/domain/general/service/app_language_service.dart' as _i477;
import 'package:core/domain/general/service/clipboard_service.dart' as _i128;
import 'package:core/domain/general/service/feature_flags_service.dart'
    as _i870;
import 'package:core/domain/general/service/general_service.dart' as _i740;
import 'package:core/domain/general/service/remote_config_service.dart'
    as _i905;
import 'package:core/domain/general/service/theme_service.dart' as _i1014;
import 'package:core/domain/general/use_case/get_app_store_page_id_use_case.dart'
    as _i672;
import 'package:core/domain/general/use_case/get_feature_flags_use_case.dart'
    as _i323;
import 'package:core/domain/general/use_case/get_google_play_page_id_use_case.dart'
    as _i659;
import 'package:core/presentation/language_provider/language_provider.dart'
    as _i486;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_remote_config/firebase_remote_config.dart' as _i627;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:injectable/injectable.dart' as _i526;
import 'package:package_info_plus/package_info_plus.dart' as _i655;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

const String _dev = 'dev';
const String _prod = 'prod';
const String _staging = 'staging';

class CorePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final firebaseRemoteConfigModule = _$FirebaseRemoteConfigModule();
    final packageInfoModule = _$PackageInfoModule();
    final firestoreModule = _$FirestoreModule();
    final sharedPreferencesModule = _$SharedPreferencesModule();
    final flutterSecureStorageModule = _$FlutterSecureStorageModule();
    final envsModule = _$EnvsModule();
    final dioModule = _$DioModule();
    gh.singleton<_i627.FirebaseRemoteConfig>(
        () => firebaseRemoteConfigModule.remoteConfig);
    await gh.lazySingletonAsync<_i655.PackageInfo>(
      () => packageInfoModule.packageInfo,
      preResolve: true,
    );
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firestoreModule.firestore);
    gh.lazySingleton<_i740.GeneralService>(() => _i740.GeneralService());
    gh.lazySingleton<_i460.SharedPreferencesAsync>(
      () => sharedPreferencesModule.sharedPreferences,
      registerFor: {
        _dev,
        _prod,
        _staging,
      },
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => flutterSecureStorageModule.flutterSecureStorage,
      registerFor: {
        _dev,
        _prod,
        _staging,
      },
    );
    gh.lazySingleton<_i128.ClipboardService>(
        () => _i884.ClipboardServiceImpl());
    gh.lazySingleton<_i937.Envs>(
      () => envsModule.envs,
      registerFor: {
        _dev,
        _staging,
        _prod,
      },
    );
    gh.singleton<_i454.FirebaseRemoteConfigDataSource>(
      () => _i454.DevFirebaseRemoteConfigDataSource(
          gh<_i627.FirebaseRemoteConfig>()),
      registerFor: {
        _dev,
        _staging,
      },
    );
    gh.singleton<_i477.AppLanguageService>(
        () => _i921.AppLanguageServiceImpl(gh<_i460.SharedPreferencesAsync>()));
    gh.factory<_i1014.ThemeService>(
        () => _i268.ThemeServiceImpl(gh<_i460.SharedPreferencesAsync>()));
    gh.singleton<_i454.FirebaseRemoteConfigDataSource>(
      () => _i454.ProdFirebaseRemoteConfigDataSource(
          gh<_i627.FirebaseRemoteConfig>()),
      registerFor: {_prod},
    );
    gh.singleton<_i486.LanguageProvider>(
        () => _i486.LanguageProvider(gh<_i477.AppLanguageService>()));
    gh.singleton<_i905.RemoteConfigService>(() => _i211.RemoteConfigServiceImpl(
        gh<_i454.FirebaseRemoteConfigDataSource>()));
    gh.factory<_i672.GetAppStorePageIdUseCase>(
        () => _i672.GetAppStorePageIdUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i659.GetGooglePlayPageIdUseCase>(() =>
        _i659.GetGooglePlayPageIdUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i323.GetFeatureFlagsUseCase>(
        () => _i323.GetFeatureFlagsUseCase(gh<_i905.RemoteConfigService>()));
    gh.lazySingleton<_i870.FeatureFlagsService>(
        () => _i64.FeatureFlagsServiceImpl(
              gh<_i937.Envs>(),
              gh<_i323.GetFeatureFlagsUseCase>(),
            ));
    gh.singleton<_i888.AppInfoService>(() => _i414.AppInfoServiceImpl(
          gh<_i655.PackageInfo>(),
          gh<_i672.GetAppStorePageIdUseCase>(),
          gh<_i659.GetGooglePlayPageIdUseCase>(),
        ));
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.dio(gh<_i937.Envs>()),
      registerFor: {
        _dev,
        _prod,
        _staging,
      },
    );
    gh.factory<_i481.AppInitializationService>(() =>
        _i52.AppInitializationServiceImpl(
            gh<_i454.FirebaseRemoteConfigDataSource>()));
  }
}

class _$FirebaseRemoteConfigModule extends _i43.FirebaseRemoteConfigModule {}

class _$PackageInfoModule extends _i288.PackageInfoModule {}

class _$FirestoreModule extends _i406.FirestoreModule {}

class _$SharedPreferencesModule extends _i458.SharedPreferencesModule {}

class _$FlutterSecureStorageModule extends _i322.FlutterSecureStorageModule {}

class _$EnvsModule extends _i815.EnvsModule {}

class _$DioModule extends _i295.DioModule {}
