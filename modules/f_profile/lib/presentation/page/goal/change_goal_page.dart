import 'package:core/domain/enums/goal.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_radio_list_tile.dart';
import 'package:design_system/presentation/widgets/components/dor_loading_box.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/goal_extension.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:f_profile/presentation/page/goal/cubit/change_goal_cubit.dart';
import 'package:f_profile/presentation/page/goal/cubit/change_goal_presentation_event.dart';
import 'package:f_profile/presentation/page/goal/cubit/change_goal_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ChangeGoalPage extends HookWidget {
  const ChangeGoalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ChangeGoalCubit cubit = useBloc<ChangeGoalCubit>();
    final ChangeGoalState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (ChangeGoalPresentationEvent event) => _listener(event, context),
    );

    useOnce(cubit.init);

    return Scaffold(
      backgroundColor: context.colors.neutral,
      appBar: DorTopAppBar(
        title: FProfileStrings.of(context).change_goal_page_title,
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
      ),
      body: switch (state) {
        ChangeGoalStateInitial() => const DorLoadingBox(),
        ChangeGoalStateError() => _buildErrorState(context, cubit),
        ChangeGoalStateLoaded() => _buildGoalList(context, cubit, state),
        ChangeGoalStateLoading() => _buildGoalList(context, cubit, state),
      },
      bottomNavigationBar: switch (state) {
        ChangeGoalStateLoaded(:final Goal currentGoal, :final Goal selectedGoal) => _SaveButton(
          cubit: cubit,
          enabled: currentGoal != selectedGoal,
          isLoading: false,
        ),
        ChangeGoalStateLoading() => _SaveButton(
          cubit: cubit,
          enabled: false,
          isLoading: true,
        ),
        _ => null,
      },
    );
  }

  Widget _buildErrorState(BuildContext context, ChangeGoalCubit cubit) => Center(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.sm),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            FProfileStrings.of(context).change_goal_page_error,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing.m),
          DorButton.filled(
            text: FProfileStrings.of(context).change_goal_page_retry,
            onPressed: cubit.init,
          ),
        ],
      ),
    ),
  );

  Widget _buildGoalList(BuildContext context, ChangeGoalCubit cubit, ChangeGoalState state) {
    final Goal selectedGoal = switch (state) {
      ChangeGoalStateLoaded(:final Goal selectedGoal) => selectedGoal,
      ChangeGoalStateLoading(:final Goal selectedGoal) => selectedGoal,
      _ => Goal.values.first,
    };

    final bool isLoading = state is ChangeGoalStateLoading;

    return RadioGroup<Goal>(
      onChanged: (Goal? value) => value != null && !isLoading ? cubit.selectGoal(value) : null,
      groupValue: selectedGoal,
      child: Padding(
        padding: EdgeInsets.all(context.spacing.sm),
        child: SingleChildScrollView(
          child: Column(
            spacing: context.spacing.xs,
            children: Goal.values
                .map<Widget>(
                  (Goal goal) => DorRadioIconListTile<Goal>(
                    value: goal,
                    onTap: () => isLoading ? null : cubit.selectGoal(goal),
                    icon: goal.icon,
                    title: goal.toString(),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _listener(ChangeGoalPresentationEvent event, BuildContext context) => switch (event) {
    ChangeGoalSuccess() => _onSuccess(context),
    ChangeGoalError() => _onError(context),
  };

  void _onSuccess(BuildContext context) {
    ScaffoldMessenger.of(context).showDorSnackBar(
      context: context,
      text: FProfileStrings.of(context).change_goal_page_success,
    );
    Navigator.of(context).pop();
  }

  void _onError(BuildContext context) {
    ScaffoldMessenger.of(context).showDorSnackBar(
      context: context,
      text: FProfileStrings.of(context).change_goal_page_error,
    );
  }
}

class _SaveButton extends StatelessWidget {
  final ChangeGoalCubit cubit;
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
        onPressed: enabled && !isLoading ? cubit.saveGoal : null,
        isLoading: isLoading,
        text: FProfileStrings.of(context).change_goal_page_save_button,
      ),
    ),
  );
}
