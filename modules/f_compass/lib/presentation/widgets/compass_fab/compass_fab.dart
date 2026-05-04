import 'package:core/utils/navigation_callback.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/widgets/compass_continue_chat_bottom_sheet.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_cubit.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_presentation_event.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_state.dart';
import 'package:f_compass/presentation/widgets/compass_limit_reached_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

typedef CompassFabActiveChatNavigationCallback = void Function(BuildContext context, CompassChat chat);

const double _compassLoaderSize = 20.0;

class CompassFab extends HookWidget {
  final NavigationCallback onGoToCompass;
  final NavigationCallback onGoToPaywall;
  final CompassFabActiveChatNavigationCallback onGoToActiveChat;

  const CompassFab({
    required this.onGoToCompass,
    required this.onGoToActiveChat,
    required this.onGoToPaywall,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CompassFabCubit cubit = useBloc<CompassFabCubit>();
    final CompassFabState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (CompassFabPresentationEvent event) => _handlePresentationEvent(event, cubit, context),
    );

    return FloatingActionButton(
      isExtended: true,
      tooltip: FCompassStrings.of(context).compass_floating_action_button_label,
      backgroundColor: switch (state) {
        CompassFabIdle() => context.colors.primary.shade20,
        CompassFabLoading() => context.colors.neutral.shade0.withValues(alpha: 0.16),
      },
      shape: const CircleBorder(),
      elevation: 0,
      onPressed: cubit.tryOpenChat,
      child: switch (state) {
        CompassFabIdle() => SvgPicture.asset(Assets.images.svg.icons.fab),
        CompassFabLoading() => DorLoader(
          size: _compassLoaderSize,
          color: context.colors.neutral.shade0.withValues(alpha: 0.32),
        ),
      },
    );
  }

  void _handlePresentationEvent(CompassFabPresentationEvent event, CompassFabCubit cubit, BuildContext context) =>
      switch (event) {
        CompassFabFailure() => context.showSnackBar(
          message: FCompassStrings.of(context).compass_floating_action_button_error_snackbar_message,
        ),
        CompassFabActiveChatNotFound() => onGoToCompass(context),
        CompassFabActiveChatFound() => showModalBottomSheet<void>(
          useRootNavigator: true,
          context: context,
          builder: (BuildContext context) => CompassContinueChatBottomSheet(
            onContinueChat: () => cubit.resumeChat(event.chat),
            onStartNewChat: () async {
              await cubit.startNewChat(event.chat);
              Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
            },
          ),
        ),
        CompassFabStartNewChat() => onGoToCompass(context),
        CompassFabResumeChat() => onGoToActiveChat(context, event.chat),
        CompassFabChatQuotaReached() => context.showBottomSheet<void>(
          body: CompassLimitReachedBottomSheet(onGoToPaywall: () => onGoToPaywall(context)),
        ),
      };
}
