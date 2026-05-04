import 'package:app/generated/assets.gen.dart';
import 'package:app/generated/l10n.dart';
import 'package:app/presentation/page/error/cubit/generic_error_page_cubit.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_legal/domain/use_case/get_contact_url_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

import 'package:core/domain/general/service/general_service.dart';

enum _LogoutActionResult { confirmed, canceled }

class GenericErrorPage extends HookWidget {
  final NavigationCallback onRefresh;
  final NavigationCallback onLogout;

  const GenericErrorPage({
    required this.onRefresh,
    required this.onLogout,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final GenericErrorPageCubit cubit = useBloc<GenericErrorPageCubit>();
    useOnce(cubit.init);
    final GenericErrorPageState state = useBlocBuilder(cubit);
    final AppTypography typography = context.typography;
    return DorScaffold(
      showAppBar: state is GenericErrorPageLoggedInState,
      appBar: state is GenericErrorPageLoggedInState
          ? AppBar(
              backgroundColor: context.colors.neutral.shade90,
              automaticallyImplyLeading: false,
              actions: <Widget>[
                DorButton.text(
                  text: AppStrings.of(context).generic_error_page_log_out_button_label,
                  onPressed: () async {
                    final _LogoutActionResult? result = await showAdaptiveDialog<_LogoutActionResult>(
                      context: context,
                      builder: (BuildContext context) => DorDialog(
                        title: AppStrings.of(context).generic_error_page_log_out_dialog_title,
                        message: AppStrings.of(context).generic_error_page_log_out_dialog_message,
                        actions: <DorDialogAction>[
                          DorDialogAction(
                            label: AppStrings.of(context).generic_error_page_log_out_dialog_cancel_button_label,
                            onPressed: () => context.pop(_LogoutActionResult.canceled),
                          ),
                          DorDialogAction(
                            label: AppStrings.of(context).generic_error_page_log_out_dialog_confirm_button_label,
                            onPressed: () => context.pop(_LogoutActionResult.confirmed),
                          ),
                        ],
                      ),
                    );
                    if (result == _LogoutActionResult.confirmed) {
                      await cubit.logout();
                      // ignore: use_build_context_synchronously
                      onLogout(context);
                    }
                  },
                ),
              ],
            )
          : null,
      body: Center(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: context.spacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              SvgPicture.asset(Assets.images.illustrations.genericErrorPage),
              SizedBox(height: context.spacing.xl),
              Text(
                AppStrings.of(context).generic_error_page_message,
                style: typography.headlineMedium
                    .colored(context.colors.neutral.shade0)
                    .copyWith(fontWeight: FontWeight.w400),
              ),
              if (state is GenericErrorPageNoInternetState) SizedBox(height: context.spacing.sm),
              if (state is GenericErrorPageNoInternetState)
                Text(
                  AppStrings.of(context).generic_error_page_message,
                  style: typography.bodyLarge.colored(context.colors.neutral.shade20),
                ),
              SizedBox(height: context.spacing.xl),
              SizedBox(
                width: double.infinity,
                child: DorButton.elevated(
                  onPressed: () => onRefresh(context),
                  text: AppStrings.of(context).generic_error_page_refresh_button_label,
                ),
              ),
              const Spacer(),
              if (state is! GenericErrorPageNoInternetState)
                Text(AppStrings.of(context).generic_error_page_contact_prompt),
              if (state is! GenericErrorPageNoInternetState) SizedBox(height: context.spacing.xxs),
              if (state is! GenericErrorPageNoInternetState)
                DorButton.text(
                  text: AppStrings.of(context).generic_error_page_contact_button_label,
                  onPressed: () => getIt<GeneralService>().launchUrlInExternalBrowser(
                    url: getIt<GetContactUrlUseCase>().call().fold(
                      (FirebaseError error) => '',
                      (String value) => value,
                    ),
                  ),
                ),
              if (state is! GenericErrorPageNoInternetState) SizedBox(height: context.spacing.ml),
            ],
          ),
        ),
      ),
    );
  }
}
