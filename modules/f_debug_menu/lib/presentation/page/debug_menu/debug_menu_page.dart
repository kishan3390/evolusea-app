import 'package:core/utils/hooks/use_once.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_cubit.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_presentation_event.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_state.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/views/feature_flags/feature_flags_view.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/views/logs/logs_view.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/views/proxy/proxy_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

void showDebugMenu({required GlobalKey<NavigatorState> rootNavigatorKey}) => rootNavigatorKey.currentState?.push(
  MaterialPageRoute<dynamic>(
    builder: (BuildContext context) => const DebugMenuPage(),
    fullscreenDialog: true,
  ),
);

enum DebugMenuTab {
  featureFlags,
  logs,
  proxy,
}

class DebugMenuPage extends HookWidget {
  const DebugMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DebugMenuCubit cubit = useBloc();
    final DebugMenuState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (DebugMenuPresentationEvent event) => _listener(event, context),
    );

    useOnce(cubit.loadDebugData);

    final TabController tabController = useTabController(initialLength: DebugMenuTab.values.length);

    return Scaffold(
      appBar: AppBar(
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: TabBar(
            controller: tabController,
            tabs: DebugMenuTab.values.map((DebugMenuTab e) => Tab(text: e.name)).toList(growable: false),
          ),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: <Widget>[
          FeatureFlagsView(
            featureFlags: (state is DebugMenuLoadedState) ? state.featureFlags : null,
            onFeatureFlagValueChanged: cubit.setFeatureFlagValueAndReloadData,
          ),
          const LogsView(),
          ProxyView(
            onProxyClear: cubit.clearProxy,
            onProxySet: cubit.setProxy,
            proxy: (state is DebugMenuLoadedState) ? state.proxy : null,
          ),
        ],
      ),
    );
  }

  void _listener(DebugMenuPresentationEvent event, BuildContext context) => switch (event) {
    _ => () {},
  };
}
