import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_forced_update/generated/assets.gen.dart';
import 'package:f_forced_update/generated/l10n.dart';
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_cubit.dart';
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ForcedUpdatePage extends HookWidget {
  final NavigationCallback onUpdatedVersion;

  const ForcedUpdatePage({
    required this.onUpdatedVersion,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ForcedUpdateCubit cubit = useBloc<ForcedUpdateCubit>();

    useBlocListener<ForcedUpdateCubit, ForcedUpdateState>(cubit, _listener);

    useOnce(cubit.init);

    final FForcedUpdateStrings strings = FForcedUpdateStrings.of(context);

    return PopScope(
      canPop: false,
      child: DorScaffold(
        body: Padding(
          padding: EdgeInsets.all(context.spacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox.square(
                dimension: context.designSystem.pageImagePlaceholderSize,
                child: SvgPicture.asset(
                  Assets.images.svg.icons.systemUpdateRequired,
                  colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
                ),
              ),
              SizedBox(height: context.spacing.ml),
              Semantics(
                header: true,
                child: Text(
                  strings.force_update_page_title,
                  style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: context.spacing.xs),
              Text(
                strings.force_update_page_description,
                style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.spacing.ml),
              DorButton.filled(onPressed: cubit.launchStorePage, text: strings.force_update_page_button),
            ],
          ),
        ),
      ),
    );
  }

  void _listener(ForcedUpdateCubit cubit, ForcedUpdateState state, BuildContext context) => switch (state) {
    ForcedUpdateStateUpdatedVersion() => onUpdatedVersion(context),
    ForcedUpdateStateInitial() => doNothing(),
    ForcedUpdateStateError(failure: final GenericError failure) => context.showSnackBar(
      message: failure is HttpError ? failure.message : null,
    ),
  };
}
