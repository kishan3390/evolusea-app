import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:f_profile/presentation/page/profile/widgets/app_version/cubit/app_version_cubit.dart';
import 'package:f_profile/presentation/page/profile/widgets/app_version/cubit/app_version_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class AppVersion extends HookWidget {
  const AppVersion({super.key});

  @override
  Widget build(BuildContext context) {
    final AppVersionCubit cubit = useBloc<AppVersionCubit>();
    final AppVersionState state = useBlocBuilder(cubit);

    return Text(
      FProfileStrings.of(context).app_version(state.version),
      textAlign: TextAlign.center,
      style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
    );
  }
}
