import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/presentation/widgets/components/dor_step_indicator_subpage.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_onboarding/generated/l10n.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_cubit.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_presentation_event.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_state.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_fifth_step.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_first_step.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_fourth_step.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_second_step.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_sixth_step.dart';
import 'package:f_onboarding/presentation/onboarding/steps/onboarding_third_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class PersonalDataOnboardingPage extends HookWidget {
  final NavigationCallback onOnboardingCompleted;

  const PersonalDataOnboardingPage({
    required this.onOnboardingCompleted,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final PersonalDataOnboardingCubit cubit = useBloc();
    final PersonalDataOnboardingState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (PersonalDataOnboardingPresentationEvent event) => _listener(event, context),
    );

    useOnce(() => cubit);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return DorStepIndicatorSubpage(
      isIndicatorVisible: false,
      isLoading: state is PersonalDataOnboardingAggregateState && state.isLoading,
      onFinished: cubit.finish,
      stepValidator: (int index) {
        if (index == 0) {
          return _validateFirstStep(state, cubit);
        }
        return true;
      },
      onPageChanged: (int index) {
        if (index == 1) {
          cubit.logGoalViewed();
        }
        if (index == 2) {
          cubit.logGoalSelected(state.goal);
          cubit.logCompassPersonalityViewed();
        }
        if (index == 3) {
          cubit.logCompassPersonalitySelectionViewed();
        }
        if (index == 4) {
          cubit.logCompassPersonalitySelected(state.compassPersonality);
          cubit.logPrivacyPolicyViewed();
        }
        if (index == 5) {
          cubit.logOnboardingCompletedViewed();
        }
      },
      steps: <Widget>[
        BlocProvider<PersonalDataOnboardingCubit>.value(
          value: cubit,
          child: OnboardingFirstStep(cubit: cubit, state: state as PersonalDataOnboardingAggregateState),
        ),
        OnboardingSecondStep(cubit: cubit, state: state),
        const OnboardingThirdStep(),
        OnboardingFourthStep(cubit: cubit, state: state),
        const OnboardingFifthStep(),
        const OnboardingSixthStep(),
      ],
    );
  }

  bool _validateFirstStep(
    PersonalDataOnboardingState personalDataOnboardingState,
    PersonalDataOnboardingCubit personalDataOnboardingCubit,
  ) {
    final bool isValid = (personalDataOnboardingState as PersonalDataOnboardingAggregateState).firstStep.isValid;
    if (!isValid) {
      personalDataOnboardingCubit.invalidateFirstStep();
    } else {
      personalDataOnboardingCubit.logProfileSetupProvided();
    }
    return isValid;
  }

  void _listener(PersonalDataOnboardingPresentationEvent event, BuildContext context) => switch (event) {
    PersonalDataOnboardingError(message: final String? message) => context.showSnackBar(message: message),
    PersonalDataOnboardingSuccess() => () {
      onOnboardingCompleted(context);
      ScaffoldMessenger.of(
        context,
      ).showDorSnackBar(
        context: context,
        text: FOnboardingStrings.of(context).onboarding_page_profile_success_snackbar,
      );
    }(),
  };
}
