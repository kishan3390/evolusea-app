import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/assets.gen.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_cubit.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class GoogleSignInButton extends HookWidget {
  final NavigationCallback onSuccess;
  final NavigationCallback onSuccessNewUser;

  const GoogleSignInButton({
    required this.onSuccess,
    required this.onSuccessNewUser,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final GoogleSignInCubit cubit = useBloc<GoogleSignInCubit>();

    useBlocListener<GoogleSignInCubit, GoogleSignInState>(cubit, _listener);

    return DorIconButton.outlined(
      icon: Assets.images.svg.icons.google,
      onPressed: () {
        getIt<AnalyticsService>().logEvent(event: AnalyticsEventTypes.authLoginGoogleTapped);
        cubit.signIn();
      },
      semanticsLabel: FAuthenticationStrings.of(context).google_sign_in_button_semantics_label,
    );
  }

  void _listener(GoogleSignInCubit cubit, GoogleSignInState state, BuildContext context) {
    final AnalyticsService analyticsService = getIt<AnalyticsService>();
    switch (state) {
      case GoogleSignInSuccess():
        analyticsService.logEvent(event: AnalyticsEventTypes.authLoginGoogleSucceeded);
        onSuccess(context);
      case GoogleSignInNewUser():
        analyticsService.logEvent(event: AnalyticsEventTypes.authLoginGoogleSucceeded);
        onSuccessNewUser(context);
      case GoogleSignInFailure():
        analyticsService.logEvent(event: AnalyticsEventTypes.authLoginGoogleFailed);
        context.showSnackBar();
      case GoogleSignInInitial():
        doNothing();
    };
  }
}
