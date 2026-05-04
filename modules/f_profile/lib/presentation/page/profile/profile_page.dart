import 'dart:io';

import 'package:core/utils/extensions/iterable_extension.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_loading_box.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_presentation_event.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_state.dart';
import 'package:f_profile/presentation/page/profile/widgets/app_version/app_version.dart';
import 'package:f_profile/presentation/page/profile/widgets/profile_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ProfilePage extends HookWidget {
  final NavigationCallback onLoggedOut;
  final NavigationCallback onGoToPersonalDetails;
  final NavigationCallback onGoToChangePassword;
  final NavigationCallback onGoToChangeGoal;
  final NavigationCallback onGoToChangeCompassPersonality;
  final NavigationCallback onGoToNotificationsCenter;
  final NavigationCallback onGoToTermsAndConditions;
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToDeleteAccount;
  final NavigationCallback onGoToPaywall;
  final NavigationCallback onGoToContact;

  const ProfilePage({
    required this.onLoggedOut,
    required this.onGoToPersonalDetails,
    required this.onGoToChangePassword,
    required this.onGoToChangeGoal,
    required this.onGoToChangeCompassPersonality,
    required this.onGoToNotificationsCenter,
    required this.onGoToTermsAndConditions,
    required this.onGoToPrivacyPolicy,
    required this.onGoToDeleteAccount,
    required this.onGoToPaywall,
    required this.onGoToContact,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ProfileCubit cubit = useBloc<ProfileCubit>();
    final ProfileState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (ProfilePresentationEvent event) => _listener(cubit, event, context),
    );

    useOnce(cubit.init);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return DorScaffold(
      body: switch (state) {
        ProfileStateInitial() => const DorLoadingBox(),
        ProfileStateLoaded() => SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: <Widget>[
              ProfileHeader(
                username: state.username,
                location: state.countryCode.toString(),
                belief: state.belief.toString(),
                onGoPremiumPressed: onGoToPaywall,
                onGoToManagePremium: cubit.openStore,
                isPremium: state.isPremium,
              ),
              ColoredBox(
                color: context.colors.primary,
                child: const DorRoundedContainer(
                  child: SizedBox(width: double.infinity),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: context.spacing.sm,
                  top: context.spacing.xxs,
                  right: context.spacing.sm,
                  bottom: context.spacing.sm,
                ),
                child: Column(
                  children: <Widget>[
                    _AccountSection(
                      cubit: cubit,
                      state: state,
                      onGoToPersonalDetails: onGoToPersonalDetails,
                      onGoToChangePassword: onGoToChangePassword,
                      onGoToChangeGoal: onGoToChangeGoal,
                      onGoToChangeCompassPersonality: onGoToChangeCompassPersonality,
                    ),
                    SizedBox(height: context.spacing.m),
                    _LegalSection(
                      onGoToTermsAndConditions: onGoToTermsAndConditions,
                      onGoToPrivacyPolicy: onGoToPrivacyPolicy,
                      onGoToContact: onGoToContact,
                    ),
                    SizedBox(height: context.spacing.m),
                    _AccountActionsSection(
                      cubit: cubit,
                      onGoToDeleteAccount: onGoToDeleteAccount,
                    ),
                    SizedBox(height: context.spacing.m),
                    const AppVersion(),
                  ],
                ),
              ),
            ],
          ),
        ),
      },
    );
  }

  void _listener(ProfileCubit cubit, ProfilePresentationEvent event, BuildContext context) {
    switch (event) {
      case ProfileLoggedOut():
        onLoggedOut(context);
        WidgetsBinding.instance.addPostFrameCallback(
          (_) {
            if (context.mounted) {
              context.showSnackBar(
                message: event.isSuccessful
                    ? FProfileStrings.current.logged_out_success_message
                    : FProfileStrings.current.logged_out_failure_message,
              );
            }
          },
        );
      case ProfileOpenStoreError():
        context.showSnackBar(
          message: FProfileStrings.of(context).profile_page_open_store_error(
            Platform.isAndroid
                ? FProfileStrings.of(context).profile_page_google_play
                : FProfileStrings.of(context).profile_page_app_store,
          ),
        );
    }
  }
}

class _AccountSection extends StatelessWidget {
  final NavigationCallback onGoToPersonalDetails;
  final NavigationCallback onGoToChangePassword;
  final NavigationCallback onGoToChangeGoal;
  final NavigationCallback onGoToChangeCompassPersonality;
  final ProfileCubit cubit;
  final ProfileStateLoaded state;

  const _AccountSection({
    required this.cubit,
    required this.state,
    required this.onGoToPersonalDetails,
    required this.onGoToChangePassword,
    required this.onGoToChangeGoal,
    required this.onGoToChangeCompassPersonality,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = <Widget>[
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_personal_data,
        iconPath: Assets.images.svg.icons.editDetails,
        isFirst: true,
        onTap: () => onGoToPersonalDetails(context),
      ),
      _ProfileListElement(
        onTap: () => onGoToChangePassword(context),
        title: FProfileStrings.of(context).profile_page_change_password,
        iconPath: Assets.images.svg.icons.changePassword,
      ),
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_change_goal,
        iconPath: Assets.images.svg.icons.editGoal,
        onTap: () => onGoToChangeGoal(context),
      ),
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_compass_tone,
        iconPath: Assets.images.svg.icons.editChatTone,
        isLast: true,
        onTap: () => onGoToChangeCompassPersonality(context),
      ),
    ];

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.designSystem.dorCardBorderRadius),
        border: Border.all(color: context.colors.neutral.shade20),
      ),
      child: Column(
        children: items
            .intersperse(
              DorDivider(
                endIndent: context.spacing.s,
                indent: context.spacing.s,
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _LegalSection extends StatelessWidget {
  final NavigationCallback onGoToTermsAndConditions;
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToContact;

  const _LegalSection({
    required this.onGoToTermsAndConditions,
    required this.onGoToPrivacyPolicy,
    required this.onGoToContact,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = <Widget>[
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_contact,
        iconPath: Assets.images.svg.icons.mailOutline,
        isFirst: true,
        onTap: () => onGoToContact(context),
      ),
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_privacy_policy,
        iconPath: Assets.images.svg.icons.shieldCheckOutline,
        onTap: () => onGoToPrivacyPolicy(context),
      ),
      _ProfileListElement(
        title: FProfileStrings.of(context).profile_page_terms_and_conditions,
        iconPath: Assets.images.svg.icons.text,
        isLast: true,
        onTap: () => onGoToTermsAndConditions(context),
      ),
    ];
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.designSystem.dorCardBorderRadius),
        border: Border.all(color: context.colors.neutral.shade20),
      ),
      child: Column(
        children: items
            .intersperse(
              DorDivider(
                endIndent: context.spacing.s,
                indent: context.spacing.s,
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _AccountActionsSection extends StatelessWidget {
  final NavigationCallback onGoToDeleteAccount;
  final ProfileCubit cubit;

  const _AccountActionsSection({
    required this.cubit,
    required this.onGoToDeleteAccount,
  });

  @override
  Widget build(BuildContext context) => DecoratedBox(
    position: DecorationPosition.foreground,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(context.designSystem.dorCardBorderRadius),
      border: Border.all(color: context.colors.neutral.shade20),
    ),
    child: Column(
      children: <Widget>[
        _LogoutElement(cubit: cubit, isFirst: true),
        DorDivider(
          endIndent: context.spacing.s,
          indent: context.spacing.s,
        ),
        _ProfileListElement(
          title: FProfileStrings.of(context).profile_page_delete_account,
          iconPath: Assets.images.svg.icons.delete,
          isLast: true,
          onTap: () => onGoToDeleteAccount(context),
        ),
      ],
    ),
  );
}

class _ProfileListElement extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;
  final bool isFirst;
  final bool isLast;

  const _ProfileListElement({
    required this.title,
    required this.iconPath,
    required this.onTap,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) => Material(
    borderRadius: _getBorderRadius(context),
    color: context.colors.neutral.shade99,
    child: InkWell(
      borderRadius: _getBorderRadius(context),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.s,
          vertical: context.spacing.sm,
        ),
        child: Row(
          spacing: context.spacing.xs,
          children: <Widget>[
            SizedBox(
              width: context.spacing.m,
              height: context.spacing.m,
              child: SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
              ),
            ),
            Expanded(
              child: Text(
                title,
                style: context.typography.labelLarge.colored(context.colors.neutral.shade0),
              ),
            ),
            SvgPicture.asset(
              Assets.images.svg.icons.navigateNext,
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
              width: context.spacing.sm,
              height: context.spacing.sm,
            ),
          ],
        ),
      ),
    ),
  );

  BorderRadius _getBorderRadius(BuildContext context) => BorderRadius.vertical(
    top: isFirst ? Radius.circular(context.designSystem.dorCardBorderRadius) : Radius.zero,
    bottom: isLast ? Radius.circular(context.designSystem.dorCardBorderRadius) : Radius.zero,
  );
}

class _LogoutElement extends StatelessWidget {
  final ProfileCubit cubit;
  final bool isFirst;

  const _LogoutElement({required this.cubit, this.isFirst = false});

  @override
  Widget build(BuildContext context) => _ProfileListElement(
    title: FProfileStrings.of(context).profile_page_logout,
    iconPath: Assets.images.svg.icons.logout,
    isFirst: isFirst,
    onTap: () => _showConfirmLogoutDialog(context, cubit),
  );

  void _showConfirmLogoutDialog(BuildContext context, ProfileCubit cubit) => showAdaptiveDialog<void>(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) => _LogoutUserDialog(
      onLogoutPressed: cubit.logout,
    ),
  );
}

class _LogoutUserDialog extends HookWidget {
  const _LogoutUserDialog({required this.onLogoutPressed});

  final Future<void> Function() onLogoutPressed;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState(false);

    return PopScope(
      canPop: false,
      child: AbsorbPointer(
        absorbing: isLoading.value,
        child: DorDialog(
          titleTextAlign: TextAlign.start,
          title: FProfileStrings.of(context).profile_page_logout_confirmation_title,
          message: FProfileStrings.of(context).profile_page_logout_confirmation_message,
          actions: <DorDialogAction>[
            DorDialogAction(
              onPressed: Navigator.of(context).pop,
              label: FProfileStrings.of(context).profile_page_logout_confirmation_cancel,
              enabled: !isLoading.value,
            ),
            DorDialogAction(
              isLoading: isLoading.value,
              label: FProfileStrings.of(context).profile_page_logout_confirmation_confirm,
              onPressed: () async {
                isLoading.value = true;
                await onLogoutPressed();
                isLoading.value = false;
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
