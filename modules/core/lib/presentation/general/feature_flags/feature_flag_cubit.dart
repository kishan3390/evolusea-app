import 'dart:async';

import 'package:core/domain/general/service/feature_flags_service.dart';
import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:flutter/cupertino.dart';

abstract class FeatureFlagCubit extends DorCubit<bool> {
  final FeatureFlagsService _featureFlagsService;
  final RemoteConfigService _remoteConfigService;

  FeatureFlagCubit(this._featureFlagsService, this._remoteConfigService) : super(false);

  late StreamSubscription<void> _remoteConfigUpdateStreamSubscription;

  @protected
  String get featureFlagKey;

  void init() {
    emit(_getFeatureFlagValue());
    _remoteConfigUpdateStreamSubscription = _remoteConfigService.remoteConfigUpdateStream.listen((_) {
      emit(_getFeatureFlagValue());
    });
  }

  bool _getFeatureFlagValue() => _featureFlagsService.featureFlags[featureFlagKey] ?? false;

  @override
  Future<void> close() {
    _remoteConfigUpdateStreamSubscription.cancel();
    return super.close();
  }
}
