import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/regex_restricted_field.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_loading_box.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/select_belief_system_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/select_country_code_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/formz_picker_field.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/strict_text_limiting_text_input_formatter.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_cubit.dart';
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_presentation_event.dart';
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

const int _usernameMaxLength = 30;

class EditPersonalDataPage extends HookWidget {
  const EditPersonalDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final EditPersonalDataCubit cubit = useBloc<EditPersonalDataCubit>();
    final EditPersonalDataState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (EditPersonalDataPresentationEvent event) => _listener(event, context),
    );

    useOnce(cubit.init);

    return switch (state) {
      EditPersonalDataStateInitial() => const Scaffold(body: DorLoadingBox()),
      EditPersonalDataStateError() => _ErrorState(cubit: cubit),
      EditPersonalDataStateLoaded() => _LoadedState(cubit: cubit, state: state),
    };
  }

  void _listener(EditPersonalDataPresentationEvent event, BuildContext context) => switch (event) {
    EditPersonalDataSuccess() => _onSuccess(context),
    EditPersonalDataError() => _onError(context),
  };

  void _onSuccess(BuildContext context) {
    context.showSnackBar(
      message: FProfileStrings.of(context).edit_personal_data_page_success,
    );
    Navigator.of(context).pop();
  }

  void _onError(BuildContext context) {
    context.showSnackBar(
      message: FProfileStrings.of(context).edit_personal_data_page_error,
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.cubit});

  final EditPersonalDataCubit cubit;

  @override
  Widget build(BuildContext context) => DorScaffold(
    showAppBar: true,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      title: Text(FProfileStrings.of(context).edit_personal_data_page_title),
      centerTitle: true,
    ),
    body: Center(
      child: Padding(
        padding: EdgeInsets.all(context.spacing.sm),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              FProfileStrings.of(context).edit_personal_data_page_error,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.spacing.m),
            DorButton.filled(
              text: FProfileStrings.of(context).edit_personal_data_page_retry,
              onPressed: cubit.init,
            ),
          ],
        ),
      ),
    ),
  );
}

class _LoadedState extends HookWidget {
  const _LoadedState({required this.cubit, required this.state});

  final EditPersonalDataCubit cubit;
  final EditPersonalDataStateLoaded state;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<BeliefSystem?> beliefSystem = useState<BeliefSystem?>(
      state.beliefSystem.value,
    );
    final ValueNotifier<CountryCode?> countryCode = useState<CountryCode?>(
      state.countryCode.value,
    );

    return BlocProvider<EditPersonalDataCubit>.value(
      value: cubit,
      child: DorScaffold(
        showAppBar: true,
        appBar: AppBar(
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarBrightness:  Brightness.light ,
            statusBarIconBrightness:  Brightness.dark ,
          ),
          backgroundColor: Colors.transparent,
          title: Text(FProfileStrings.of(context).edit_personal_data_page_title),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(context.spacing.sm),
            child: Column(
              spacing: context.spacing.sm,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                FormzTextField<EditPersonalDataCubit, EditPersonalDataState>(
                  label: FProfileStrings.of(context).edit_personal_data_page_username_label,
                  selector: (EditPersonalDataState state) => (state as EditPersonalDataStateLoaded).username,
                  onChanged: cubit.updateUsername,
                  validationMessages: RequiredRegexRestrictedFieldErrorMessages(
                    validationMessage: FProfileStrings.current.invalid_username_message,
                  ),
                  inputFormatters: <TextInputFormatter>[
                    StrictTextLimitingTextInputFormatter(maxLength: _usernameMaxLength),
                  ],
                  helperText: FProfileStrings.of(context).edit_personal_data_page_username_helper(
                    _usernameMaxLength,
                  ),
                  keyboardType: TextInputType.name,
                  enabled: !state.isLoading,
                ),
                FormzPickerField<EditPersonalDataCubit, EditPersonalDataState, CountryCode>(
                  onTap: () async {
                    final CountryCode? selected = await context.showBottomSheet<CountryCode>(
                      body: SelectCountryCodeBottomSheet(currentCountryCode: countryCode.value),
                    );
                    if (selected != null) {
                      countryCode.value = selected;
                      cubit.updateCountryCode(selected);
                    }
                    return countryCode.value;
                  },
                  value: countryCode.value,
                  label: FProfileStrings.of(context).edit_personal_data_page_country_label,
                  selector: (EditPersonalDataState state) => (state as EditPersonalDataStateLoaded).countryCode,
                  onChanged: cubit.updateCountryCode,
                  validationMessages: const GenericDorFormzFieldErrorMessages(),
                  enabled: !state.isLoading,
                ),
                FormzPickerField<EditPersonalDataCubit, EditPersonalDataState, BeliefSystem>(
                  onTap: () async {
                    final BeliefSystem? selected = await context.showBottomSheet<BeliefSystem>(
                      body: SelectBeliefSystemBottomSheet(beliefSystem.value),
                      isScrollControlled: false,
                    );
                    if (selected != null) {
                      beliefSystem.value = selected;
                      cubit.updateBeliefSystem(selected);
                    }
                    return beliefSystem.value;
                  },
                  value: beliefSystem.value,
                  label: FProfileStrings.of(context).edit_personal_data_page_belief_system_label,
                  selector: (EditPersonalDataState state) => (state as EditPersonalDataStateLoaded).beliefSystem,
                  onChanged: cubit.updateBeliefSystem,
                  validationMessages: const GenericDorFormzFieldErrorMessages(),
                  enabled: !state.isLoading,
                ),
                FormzTextField<EditPersonalDataCubit, EditPersonalDataState>(
                  label: FProfileStrings.of(context).edit_personal_data_page_about_you_label,
                  selector: (EditPersonalDataState state) => (state as EditPersonalDataStateLoaded).aboutYou,
                  onChanged: cubit.updateAboutYou,
                  validationMessages: const GenericOptionalLengthRestrictedFieldErrorMessages(),
                  inputFormatters: <TextInputFormatter>[
                    StrictTextLimitingTextInputFormatter(maxLength: state.aboutYou.maxLength),
                  ],
                  helperText: FProfileStrings.of(context).edit_personal_data_page_about_you_helper(
                    state.aboutYou.maxLength,
                  ),
                  hintText: FProfileStrings.of(context).edit_personal_data_page_about_you_hint,
                  minLines: 6,
                  maxLines: 10,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  enabled: !state.isLoading,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm, vertical: context.spacing.s),
            child: DorButton.filled(
              text: FProfileStrings.of(context).edit_personal_data_page_save_button,
              onPressed: state.isLoading ? null : cubit.save,
              isLoading: state.isLoading,
            ),
          ),
        ),
      ),
    );
  }
}
