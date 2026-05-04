import 'dart:async';

import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_forced_update/domain/model/maintenance_mode_params.dart';
import 'package:f_forced_update/domain/use_case/get_maintenance_mode_params_use_case.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_state.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:injectable/injectable.dart';
import 'package:version/version.dart';

@singleton
class MaintenanceModeCubit extends DorCubit<MaintenanceModeState> {
  final RemoteConfigService _remoteConfigService;
  final AppInfoService _appInfoService;
  final GetMaintenanceModeParamsUseCase _getMaintenanceModeParamsUseCase;
  final AnalyticsService _analyticsService;

  MaintenanceModeCubit(
    this._remoteConfigService,
    this._appInfoService,
    this._getMaintenanceModeParamsUseCase,
    this._analyticsService,
  ) : super(const MaintenanceModeInitialState());

  late StreamSubscription<RemoteConfigUpdate> _remoteConfigUpdateStreamSubscription;

  void init() {
    _checkMaintenanceMode();
    _subscribeToRemoteConfigUpdateStream();
  }

  void _subscribeToRemoteConfigUpdateStream() {
    _remoteConfigUpdateStreamSubscription = _remoteConfigService.remoteConfigUpdateStream.listen(
      (_) => _checkMaintenanceMode(),
    );
  }

  void _checkMaintenanceMode() {
    final MaintenanceModeParams? maintenanceModeParams = _getMaintenanceModeParamsUseCase().fold(
      (FirebaseError failure) => null,
      (MaintenanceModeParams value) => value,
    );
    // if there is no maintenance mode params, we let the app stay active
    // we assume that user is stopped in other page anyway
    if (maintenanceModeParams == null) {
      return emit(const MaintenanceModeNotActiveState());
    }
    final Version currentAppVersion = _appInfoService.appVersion;

    if (maintenanceModeParams.maintenanceActive && currentAppVersion < maintenanceModeParams.reviewAppVersion) {
      emit(const MaintenanceModeActiveState());
      unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.maintenanceMode));
    } else {
      emit(const MaintenanceModeNotActiveState());
    }
  }

  @override
  Future<void> close() async {
    await _remoteConfigUpdateStreamSubscription.cancel();
    await super.close();
  }
}
