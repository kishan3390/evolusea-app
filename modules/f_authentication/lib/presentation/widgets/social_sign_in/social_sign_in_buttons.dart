import 'dart:io';

import 'package:design_system/utils/build_context_extension.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/apple_sign_in_button.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/google_sign_in_button.dart';
import 'package:flutter/material.dart';

class SocialSignInButtons extends StatelessWidget {
  final NavigationCallback onSuccess;
  final NavigationCallback onSuccessNewUser;

  const SocialSignInButtons({
    required this.onSuccess,
    required this.onSuccessNewUser,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: context.spacing.sm,
    children: <Widget>[
      GoogleSignInButton(
        onSuccess: onSuccess,
        onSuccessNewUser: onSuccessNewUser,
      ),
      if (Platform.isIOS)
        AppleSignInButton(
          onSuccess: onSuccess,
          onSuccessNewUser: onSuccessNewUser,
        ),
    ],
  );
}
