import 'dart:io';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/constants/legal_links.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/feature_flags/social_sign_in_feature_flag_cubit.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/social_sign_in_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';

class DorLandingPage extends HookWidget {
  final Widget imageBox;
  final NavigationCallback onGoToLogin;
  final NavigationCallback onGoToRegister;
  final NavigationCallback onLoginSuccess;
  final NavigationCallback onRegisterSuccess;
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToTermsAndConditions;

  const DorLandingPage({
    required this.imageBox,
    required this.onGoToLogin,
    required this.onGoToRegister,
    required this.onLoginSuccess,
    required this.onRegisterSuccess,
    required this.onGoToPrivacyPolicy,
    required this.onGoToTermsAndConditions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final SocialSignInFeatureFlagCubit socialSignInFeatureFlagCubit = useBloc<SocialSignInFeatureFlagCubit>();
    final bool socialSignInEnabled = useBlocBuilder(socialSignInFeatureFlagCubit);

    useOnce(socialSignInFeatureFlagCubit.init);

    final AnalyticsService _analyticsService = getIt<AnalyticsService>();
    useOnce(() => _analyticsService.logEvent(event: AnalyticsEventTypes.welcomeViewed));

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: imageBox,
        ),
        ColoredBox(
          color: context.colors.primary,
          child: DorRoundedContainer(
            child: SafeArea(
              top: false,
              child: Column(
                children: <Widget>[
                  Text(
                    FAuthenticationStrings.of(context).landing_page_header,
                    style: context.typography.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: context.spacing.s),
                  Text(
                    FAuthenticationStrings.of(context).landing_page_description,
                    style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: context.spacing.m),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: DorButton.outlined(
                          onPressed: () {
                            _analyticsService.logEvent(event: AnalyticsEventTypes.loginEmailStarted);
                            onGoToLogin(context);
                          },
                          text: FAuthenticationStrings.of(context).landing_page_login_button_label,
                        ),
                      ),
                      SizedBox(width: context.spacing.xs),
                      Expanded(
                        child: DorButton.filled(
                          onPressed: () {
                            _analyticsService.logEvent(event: AnalyticsEventTypes.signupEmailStarted);
                            onGoToRegister(context);
                          },
                          text: FAuthenticationStrings.of(context).landing_page_register_button_label,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.spacing.m),
                  if (socialSignInEnabled) ...<Widget>[
                    Row(
                      spacing: context.spacing.xs,
                      children: <Widget>[
                        const Expanded(child: DorDivider()),
                        Text(
                          FAuthenticationStrings.of(context).landing_page_or_label.toUpperCase(),
                          style: context.typography.labelMedium,
                        ),
                        const Expanded(child: DorDivider()),
                      ],
                    ),
                    SizedBox(height: context.spacing.ml),
                    SocialSignInButtons(
                      onSuccess: onLoginSuccess,
                      onSuccessNewUser: onRegisterSuccess,
                    ),
                    SizedBox(height: context.spacing.m),
                    _LegalDisclaimer(
                      onGoToPrivacyPolicy,
                      onGoToTermsAndConditions,
                    ),
                    if (Platform.isAndroid)
                      SizedBox(
                        height: context.spacing.sm,
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LegalDisclaimer extends StatelessWidget {
  const _LegalDisclaimer(
    this.onGoToPrivacyPolicy,
    this.onGoToTermsAndConditions,
  );

  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToTermsAndConditions;

  @override
  Widget build(BuildContext context) {
    final TextStyle legalDisclaimerTextStyle = context.typography.bodySmall.copyWith(
      color: context.colors.neutral.shade20,
    );
    return Html(
      data: FAuthenticationStrings.of(context).landing_page_accept_legal_disclaimer(
        LegalLinks.termsAndConditions,
        LegalLinks.privacyPolicy,
      ),
      style: <String, Style>{
        'body': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.zero,
          fontSize: FontSize(legalDisclaimerTextStyle.fontSize!),
          color: legalDisclaimerTextStyle.color,
          fontFamily: legalDisclaimerTextStyle.fontFamily,
          textAlign: TextAlign.center,
        ),
        'a': Style(
          color: legalDisclaimerTextStyle.color,
          textDecoration: TextDecoration.underline,
        ),
      },
      onLinkTap: (String? url, _, __) {
        if (url == LegalLinks.privacyPolicy) {
          onGoToPrivacyPolicy(context);
        } else if (url == LegalLinks.termsAndConditions) {
          onGoToTermsAndConditions(context);
        }
      },
    );
  }
}
