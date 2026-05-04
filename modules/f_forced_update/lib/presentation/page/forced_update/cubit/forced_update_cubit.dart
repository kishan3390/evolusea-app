import 'dart:async';

import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_forced_update/domain/use_case/get_min_app_version_use_case.dart';
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_state.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:injectable/injectable.dart';
import 'package:version/version.dart';

@injectable
class ForcedUpdateCubit extends DorCubit<ForcedUpdateState> {
  final AppInfoService _appInfoService;
  final RemoteConfigService _remoteConfigService;
  final GetMinAppVersionUseCase _getMinAppVersionUseCase;
  final AnalyticsService _analyticsService;

  ForcedUpdateCubit(
    this._appInfoService,
    this._remoteConfigService,
    this._getMinAppVersionUseCase,
    this._analyticsService,
  ) : super(const ForcedUpdateStateInitial());

  late StreamSubscription<RemoteConfigUpdate> _remoteConfigUpdateSubscription;

  Future<void> init() async {
    unawaited(
      _analyticsService.logEvent(event: AnalyticsEventTypes.forcedUpdate),
    );
    _remoteConfigUpdateSubscription = _remoteConfigService.remoteConfigUpdateStream.listen(
      (RemoteConfigUpdate event) => _checkVersion(),
    );
  }

  Future<void> launchStorePage() async {
    final Either<OpenStoreError, void> result = await _appInfoService.launchStorePage();
    result.fold(
      (OpenStoreError failure) => emit(ForcedUpdateStateError(failure)),
      (_) => doNothing(),
    );
  }

  void _checkVersion() {
    final Either<FirebaseError, Version> result = _getMinAppVersionUseCase();
    final Version? minAppVersion = result.fold(
      (FirebaseError failure) => null,
      (Version value) => value,
    );

    if (minAppVersion == null) {
      return;
    }

    if (_appInfoService.appVersion >= minAppVersion) {
      emit(const ForcedUpdateStateUpdatedVersion());
    }
  }

  @override
  Future<void> close() {
    _remoteConfigUpdateSubscription.cancel();
    return super.close();
  }
}
