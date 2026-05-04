import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/general/service/feature_flags_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_debug_menu/domain/service/proxy_service.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_presentation_event.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class DebugMenuCubit extends DorCubit<DebugMenuState>
    with BlocPresentationMixin<DebugMenuState, DebugMenuPresentationEvent> {
  final ProxyService _proxyService;
  final FeatureFlagsService _featureFlagsService;

  DebugMenuCubit(
    this._proxyService,
    this._featureFlagsService,
  ) : super(const DebugMenuIdleState());

  void loadDebugData() {
    final String? currentProxy = _proxyService.getCurrentProxy();
    final Map<String, bool> featureFlags = _featureFlagsService.featureFlags;

    emit(
      DebugMenuLoadedState(
        proxy: currentProxy,
        featureFlags: featureFlags,
      ),
    );
  }

  void clearProxy() => _proxyService.clearProxy();

  void setProxy(String proxy) => _proxyService.setProxy(proxy: proxy);

  void setFeatureFlagValueAndReloadData(String key, bool value) {
    emit(const DebugMenuIdleState());

    _featureFlagsService.setValueForFeatureFlag(key, value);
    loadDebugData();
  }
}
