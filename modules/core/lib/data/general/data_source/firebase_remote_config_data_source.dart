import 'dart:async';

import 'package:core/utils/staging_environment.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';

const String _termsAndConditionsUrlKey = 'terms_and_conditions_url';

abstract class FirebaseRemoteConfigDataSource {
  Future<void> init();

  Future<void> fetchAndActivate();

  bool getBool(String key);

  String getString(String key);

  int getInt(String key);

  double getDouble(String key);

  Stream<RemoteConfigUpdate> get remoteConfigUpdateStream;
}

abstract class RealFirebaseRemoteConfigDataSource implements FirebaseRemoteConfigDataSource {
  final FirebaseRemoteConfig _remoteConfig;

  RealFirebaseRemoteConfigDataSource(this._remoteConfig);

  @protected
  RemoteConfigSettings get config;

  StreamSubscription<RemoteConfigUpdate>? _remoteConfigSubscription;

  final StreamController<RemoteConfigUpdate> _remoteConfigUpdateStreamController =
      StreamController<RemoteConfigUpdate>.broadcast();

  @override
  Future<void> init() async {
    await _remoteConfig.setConfigSettings(config);
    await _remoteConfig.setDefaults(<String, dynamic>{
      _termsAndConditionsUrlKey: 'https://www.thedroidsonroids.com/',
      // TODO(team): Change to actual values when available. Don't forget to change them in the Firebase Console as well.
    });
    await _remoteConfig.ensureInitialized();
    _remoteConfigSubscription ??= _remoteConfig.onConfigUpdated.listen((RemoteConfigUpdate event) async {
      await _remoteConfig.activate();
      _remoteConfigUpdateStreamController.add(event);
    });
  }

  @disposeMethod
  Future<void> dispose() async {
    await _remoteConfigSubscription?.cancel();
    await _remoteConfigUpdateStreamController.close();
  }

  @override
  bool getBool(String key) => _remoteConfig.getBool(key);

  @override
  String getString(String key) => _remoteConfig.getString(key);

  @override
  int getInt(String key) => _remoteConfig.getInt(key);

  @override
  double getDouble(String key) => _remoteConfig.getDouble(key);

  @override
  Future<void> fetchAndActivate() => _remoteConfig.fetchAndActivate();

  @override
  Stream<RemoteConfigUpdate> get remoteConfigUpdateStream => _remoteConfigUpdateStreamController.stream;
}

@prod
@Singleton(as: FirebaseRemoteConfigDataSource)
class ProdFirebaseRemoteConfigDataSource extends RealFirebaseRemoteConfigDataSource {
  ProdFirebaseRemoteConfigDataSource(super.remoteConfig);

  @protected
  @override
  RemoteConfigSettings get config =>
      RemoteConfigSettings(fetchTimeout: const Duration(seconds: 30), minimumFetchInterval: const Duration(hours: 12));
}

@dev
@staging
@Singleton(as: FirebaseRemoteConfigDataSource)
class DevFirebaseRemoteConfigDataSource extends RealFirebaseRemoteConfigDataSource {
  DevFirebaseRemoteConfigDataSource(super.remoteConfig);

  @protected
  @override
  RemoteConfigSettings get config =>
      RemoteConfigSettings(fetchTimeout: const Duration(seconds: 30), minimumFetchInterval: const Duration(minutes: 3));
}
