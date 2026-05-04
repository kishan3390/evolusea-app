import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/select_belief_system_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/select_country_code_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/formz_picker_field.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_onboarding/generated/l10n.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_cubit.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class OnboardingFirstStep extends HookWidget {
  const OnboardingFirstStep({required this.cubit, required this.state});

  final PersonalDataOnboardingCubit cubit;
  final PersonalDataOnboardingAggregateState state;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<BeliefSystem?> beliefSystem = useState<BeliefSystem?>(null);

    final ValueNotifier<CountryCode?> countryCode = useState<CountryCode?>(null);
    return DorScaffold(
      showAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(FOnboardingStrings.of(context).onboarding_page_profile_title),
        centerTitle: true,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: context.spacing.sm,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: context.spacing.sm),
            FormzTextField<PersonalDataOnboardingCubit, PersonalDataOnboardingState>(
              label: FOnboardingStrings.of(context).onboarding_page_profile_username_label,
              selector: (PersonalDataOnboardingState state) =>
                  (state as PersonalDataOnboardingAggregateState).firstStep.username,
              onChanged: cubit.updateFirstStepUsername,
              validationMessages: const GenericRequiredLengthRestrictedFieldErrorMessages(),
              helperText:
                  FOnboardingStrings.of(
                    context,
                  ).onboarding_page_profile_username_helper(
                    state.firstStep.username.maxLength,
                  ),
              hintText: FOnboardingStrings.of(context).onboarding_page_profile_username_hint,
              keyboardType: TextInputType.name,
            ),
            FormzPickerField<PersonalDataOnboardingCubit, PersonalDataOnboardingState, CountryCode>(
              onTap: () async => countryCode.value =
                  await context.showBottomSheet<CountryCode>(
                    body: SelectCountryCodeBottomSheet(currentCountryCode: countryCode.value),
                  ) ??
                  countryCode.value,
              value: countryCode.value,
              label: FOnboardingStrings.of(context).onboarding_page_profile_country_label,
              selector: (PersonalDataOnboardingState state) =>
                  (state as PersonalDataOnboardingAggregateState).firstStep.countryCode,
              onChanged: cubit.updateFirstStepCountryCode,
              validationMessages: const GenericDorFormzFieldErrorMessages(),
              hintText: FOnboardingStrings.of(context).onboarding_page_profile_country_hint,
            ),
            FormzPickerField<PersonalDataOnboardingCubit, PersonalDataOnboardingState, BeliefSystem>(
              onTap: () async => beliefSystem.value =
                  await context.showBottomSheet<BeliefSystem>(
                    body: SelectBeliefSystemBottomSheet(beliefSystem.value),
                    isScrollControlled: false,
                  ) ??
                  beliefSystem.value,
              value: beliefSystem.value,
              label: FOnboardingStrings.of(context).onboarding_page_profile_belief_system_label,
              selector: (PersonalDataOnboardingState state) =>
                  (state as PersonalDataOnboardingAggregateState).firstStep.beliefSystem,
              onChanged: cubit.updateFirstStepBeliefSystem,
              validationMessages: const GenericDorFormzFieldErrorMessages(),
              hintText: FOnboardingStrings.of(context).onboarding_page_profile_belief_system_hint,
              helperText: FOnboardingStrings.of(context).onboarding_page_profile_belief_system_helper,
            ),
            FormzTextField<PersonalDataOnboardingCubit, PersonalDataOnboardingState>(
              label: FOnboardingStrings.of(context).onboarding_page_profile_about_you_label,
              selector: (PersonalDataOnboardingState state) =>
                  (state as PersonalDataOnboardingAggregateState).firstStep.aboutYou,
              onChanged: cubit.updateFirstStepAboutYou,
              validationMessages: const GenericOptionalLengthRestrictedFieldErrorMessages(),
              helperText: FOnboardingStrings.of(
                context,
              ).onboarding_page_profile_about_you_helper(state.firstStep.aboutYou.maxLength),
              hintText: FOnboardingStrings.of(context).onboarding_page_profile_about_you_hint,
              minLines: 6,
              maxLines: 10,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
            ),
          ],
        ),
      ),
    );
  }
}
