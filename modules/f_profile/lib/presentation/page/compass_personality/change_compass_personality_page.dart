import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_radio_list_tile.dart';
import 'package:design_system/presentation/widgets/components/dor_loading_box.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/compass_personality_extension.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_cubit.dart';
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_presentation_event.dart';
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ChangeCompassPersonalityPage extends HookWidget {
  const ChangeCompassPersonalityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ChangeCompassPersonalityCubit cubit = useBloc<ChangeCompassPersonalityCubit>();
    final ChangeCompassPersonalityState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (ChangeCompassPersonalityPresentationEvent event) => _listener(event, context),
    );

    useOnce(cubit.init);

    return Scaffold(
      backgroundColor: context.colors.neutral,
      appBar: DorTopAppBar(
        title: FProfileStrings.of(context).change_compass_personality_page_title,
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
      ),
      body: switch (state) {
        ChangeCompassPersonalityStateInitial() => const DorLoadingBox(),
        ChangeCompassPersonalityStateError() => _buildErrorState(context, cubit),
        ChangeCompassPersonalityStateLoaded() => _buildPersonalityList(context, cubit, state),
        ChangeCompassPersonalityStateLoading() => _buildPersonalityList(context, cubit, state),
      },
      bottomNavigationBar: switch (state) {
        ChangeCompassPersonalityStateLoaded(:final CompassPersonality currentPersonality, :final CompassPersonality selectedPersonality) => _SaveButton(
          cubit: cubit,
          enabled: currentPersonality != selectedPersonality,
          isLoading: false,
        ),
        ChangeCompassPersonalityStateLoading() => _SaveButton(
          cubit: cubit,
          enabled: false,
          isLoading: true,
        ),
        _ => null,
      },
    );
  }

  Widget _buildErrorState(BuildContext context, ChangeCompassPersonalityCubit cubit) => Center(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.sm),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            FProfileStrings.of(context).change_compass_personality_page_error,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing.m),
          DorButton.filled(
            text: FProfileStrings.of(context).change_compass_personality_page_retry,
            onPressed: cubit.init,
          ),
        ],
      ),
    ),
  );

  Widget _buildPersonalityList(BuildContext context, ChangeCompassPersonalityCubit cubit, ChangeCompassPersonalityState state) {
    final CompassPersonality selectedPersonality = switch (state) {
      ChangeCompassPersonalityStateLoaded(:final CompassPersonality selectedPersonality) => selectedPersonality,
      ChangeCompassPersonalityStateLoading(:final CompassPersonality selectedPersonality) => selectedPersonality,
      _ => CompassPersonality.values.first,
    };

    final bool isLoading = state is ChangeCompassPersonalityStateLoading;

    return RadioGroup<CompassPersonality>(
      onChanged: (CompassPersonality? value) => value != null && !isLoading ? cubit.selectPersonality(value) : null,
      groupValue: selectedPersonality,
      child: Padding(
        padding: EdgeInsets.all(context.spacing.sm),
        child: SingleChildScrollView(
          child: Column(
            spacing: context.spacing.xs,
            children: CompassPersonality.values
                .map<Widget>(
                  (CompassPersonality personality) => DorRadioIconListTile<CompassPersonality>(
                    value: personality,
                    onTap: () => isLoading ? null : cubit.selectPersonality(personality),
                    icon: personality.icon,
                    title: personality.description,
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _listener(ChangeCompassPersonalityPresentationEvent event, BuildContext context) => switch (event) {
    ChangeCompassPersonalitySuccess() => _onSuccess(context),
    ChangeCompassPersonalityError() => _onError(context),
  };

  void _onSuccess(BuildContext context) {
    ScaffoldMessenger.of(context).showDorSnackBar(
      context: context,
      text: FProfileStrings.of(context).change_compass_personality_page_success,
    );
    Navigator.of(context).pop();
  }

  void _onError(BuildContext context) {
    ScaffoldMessenger.of(context).showDorSnackBar(
      context: context,
      text: FProfileStrings.of(context).change_compass_personality_page_error,
    );
  }
}

class _SaveButton extends StatelessWidget {
  final ChangeCompassPersonalityCubit cubit;
  final bool enabled;
  final bool isLoading;

  const _SaveButton({
    required this.cubit,
    required this.enabled,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.sm),
      child: DorButton.filled(
        enabled: enabled,
        onPressed: enabled && !isLoading ? cubit.savePersonality : null,
        isLoading: isLoading,
        text: FProfileStrings.of(context).change_compass_personality_page_save_button,
      ),
    ),
  );
}
