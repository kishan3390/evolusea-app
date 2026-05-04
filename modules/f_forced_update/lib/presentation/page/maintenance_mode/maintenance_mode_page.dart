import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_forced_update/generated/l10n.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_cubit.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class MaintenanceModePage extends HookWidget {
  final NavigationCallback onMaintenanceModeNotActive;

  const MaintenanceModePage({
    required this.onMaintenanceModeNotActive,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final MaintenanceModeCubit cubit = useBloc<MaintenanceModeCubit>(closeOnDispose: false);

    useBlocListener(cubit, _listener);

    final FForcedUpdateStrings strings = FForcedUpdateStrings.of(context);

    return PopScope(
      canPop: false,
      child: DorScaffold(
        body: Padding(
          padding: EdgeInsets.all(context.spacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const DorLoader(),
              SizedBox(height: context.spacing.xl),
              Semantics(
                header: true,
                child: Text(
                  strings.maintenance_mode_page_title,
                  style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: context.spacing.xs),
              Text(
                strings.maintenance_mode_page_description,
                style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _listener(MaintenanceModeCubit cubit, MaintenanceModeState state, BuildContext context) => switch (state) {
    MaintenanceModeNotActiveState() => onMaintenanceModeNotActive(context),
    _ => doNothing(),
  };
}
