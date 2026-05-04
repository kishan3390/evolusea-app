import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/go_route_builder.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/landing_page_image_box.dart';
import 'package:f_authentication/presentation/page/change_password/change_password_page.dart';
import 'package:f_authentication/presentation/page/delete_account/delete_account_page.dart';
import 'package:f_authentication/presentation/page/landing/dor_landing_page.dart';
import 'package:f_authentication/presentation/page/language_selection/language_selection_page.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/forgot_password_page.dart';
import 'package:f_authentication/presentation/page/login/login_page.dart';
import 'package:f_authentication/presentation/page/register/register_page.dart';
import 'package:f_authentication/presentation/page/verify_email/body/verify_email_loaded_body.dart';
import 'package:f_authentication/presentation/page/verify_email/verify_email_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FAuthenticationRoutes {
  static const RouteDefinition landing = RouteDefinition(
    path: '/landing',
    name: 'f_authentication_landing',
  );

  static const RouteDefinition login = RouteDefinition(
    path: 'login',
    name: 'f_authentication_login',
  );

  static const RouteDefinition register = RouteDefinition(
    path: 'register',
    name: 'f_authentication_register',
  );

  static const RouteDefinition forgotPassword = RouteDefinition(
    path: 'forgot-password',
    name: 'f_authentication_forgot_password',
  );

  static const RouteDefinition verifyEmail = RouteDefinition(
    path: 'verify-email',
    name: 'f_authentication_verify_email',
  );

  static const RouteDefinition resetPasswordConfirmation = RouteDefinition(
    path: 'reset-password-confirmation',
    name: 'f_authentication_reset_password_confirmation',
  );

  static const RouteDefinition termsAndConditions = RouteDefinition(
    path: 'terms-and-conditions',
    name: 'f_authentication_terms_and_conditions',
  );

  static const RouteDefinition termsAndConditionsFromRegister = RouteDefinition(
    path: 'terms-and-conditions',
    name: 'f_authentication_terms_and_conditions_from_register',
  );

  static const RouteDefinition privacyPolicy = RouteDefinition(
    path: 'privacy-policy',
    name: 'f_authentication_privacy_policy',
  );

  static const RouteDefinition privacyPolicyFromRegister = RouteDefinition(
    path: 'privacy-policy',
    name: 'f_authentication_privacy_policy_from_register',
  );

  static const RouteDefinition personalDataOnboarding = RouteDefinition(
    path: '/personal-data-onboarding',
    name: 'f_authentication_personal_data_onboarding',
  );

  static const RouteDefinition languageSelection = RouteDefinition(
    path: '/language-selection',
    name: 'f_authentication_language_selection',
  );

  static List<RouteBase> getSubtree({
    required NavigationCallback onLoginSuccess,
    required NavigationCallback onRegisterSuccess,
    required GoRouteBuilder termsAndConditionsRouteBuilder,
    required GoRouteBuilder privacyPolicyRouteBuilder,
  }) => <RouteBase>[
    GoRoute(
      path: landing.path,
      name: landing.name,
      builder: (BuildContext context, GoRouterState state) => DorLandingPage(
        imageBox: const LandingPageImageBox(),
        onGoToLogin: (BuildContext context) => context.goNamed(login.name),
        onGoToRegister: (BuildContext context) => context.goNamed(register.name),
        onLoginSuccess: onLoginSuccess,
        onRegisterSuccess: onRegisterSuccess,
        onGoToPrivacyPolicy: (BuildContext context) => context.goNamed(privacyPolicy.name),
        onGoToTermsAndConditions: (BuildContext context) => context.goNamed(termsAndConditions.name),
      ),
      routes: <RouteBase>[
        privacyPolicyRouteBuilder(privacyPolicy),
        termsAndConditionsRouteBuilder(termsAndConditions),
        GoRoute(
          path: login.path,
          name: login.name,
          builder: (BuildContext context, GoRouterState state) => LoginPage(
            onLoginSuccess: onLoginSuccess,
            onGoToForgotPassword: (BuildContext context) => context.pushNamed(forgotPassword.name),
          ),
          routes: <RouteBase>[
            GoRoute(
              path: forgotPassword.path,
              name: forgotPassword.name,
              builder: (BuildContext context, GoRouterState state) => ForgotPasswordPage(
                onLinkSent: (BuildContext context) => context.pushReplacementNamed(resetPasswordConfirmation.name),
              ),
            ),
          ],
        ),
        GoRoute(
          path: register.path,
          name: register.name,
          builder: (BuildContext context, GoRouterState state) => RegisterPage(
            onRegisterSuccess: (BuildContext context) => context.goNamed(verifyEmail.name),
            onGoToPrivacyPolicy: (BuildContext context) => context.goNamed(privacyPolicyFromRegister.name),
            onGoToTermsAndConditions: (BuildContext context) => context.goNamed(termsAndConditionsFromRegister.name),
          ),
          routes: <RouteBase>[
            privacyPolicyRouteBuilder(privacyPolicyFromRegister),
            termsAndConditionsRouteBuilder(termsAndConditionsFromRegister),
          ],
        ),
        GoRoute(
          path: verifyEmail.path,
          name: verifyEmail.name,
          builder: (BuildContext context, GoRouterState state) => VerifyEmailPage(
            verifyEmailType: VerifyEmailType.emailVerification,
            onSuccess: onRegisterSuccess,
          ),
        ),
        GoRoute(
          path: resetPasswordConfirmation.path,
          name: resetPasswordConfirmation.name,
          builder: (BuildContext context, GoRouterState state) => VerifyEmailPage(
            verifyEmailType: VerifyEmailType.passwordReset,
            onSuccess: onRegisterSuccess,
          ),
        ),
      ],
    ),
    GoRoute(
      path: languageSelection.path,
      name: languageSelection.name,
      builder: (BuildContext context, GoRouterState state) => const LanguageSelectionPage(),
    ),
  ];

  static GoRoute getDeleteAccountRoute({
    required RouteDefinition routeDefinition,
  }) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    pageBuilder: (BuildContext context, GoRouterState state) => CustomTransitionPage<void>(
      key: state.pageKey,
      child: DeleteAccountPage(
        onSuccess: (BuildContext context) => context.goNamed(landing.name),
      ),
      transitionsBuilder:
          (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) =>
              FadeTransition(
                opacity: animation,
                child: child,
              ),
      opaque: false,
    ),
  );

  static GoRoute getChangePasswordRoute({
    required RouteDefinition routeDefinition,
    required NavigationCallback onSuccess,
  }) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => ChangePasswordPage(
      onSuccess: onSuccess,
    ),
  );
}
