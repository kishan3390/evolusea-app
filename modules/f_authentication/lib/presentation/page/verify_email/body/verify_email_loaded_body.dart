import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum VerifyEmailType { emailVerification, passwordReset }

class VerifyEmailLoadedBody extends StatelessWidget {
  final VerifyEmailType verifyEmailType;
  final VoidCallback onSendEmailAgain;
  final int refreshCountdownInSeconds;
  final String email;
  final bool isLoading;
  final VoidCallback onPop;

  const VerifyEmailLoadedBody({
    required this.verifyEmailType,
    required this.refreshCountdownInSeconds,
    required this.email,
    required this.isLoading,
    required this.onSendEmailAgain,
    required this.onPop,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bool canResendEmail = refreshCountdownInSeconds == 0;

    return PopScope(
      onPopInvokedWithResult: (_, _) => onPop,
      child: DorSubpageScaffold(
        onBackButtonPressed: onPop,
        scrollable: false,
        title: verifyEmailType == VerifyEmailType.emailVerification
            ? FAuthenticationStrings.of(context).verify_email_page_email_verification_header
            : FAuthenticationStrings.of(context).verify_email_page_reset_password_header,
        subtitleRichText: RichText(
          text: TextSpan(
            text: verifyEmailType == VerifyEmailType.emailVerification
                ? FAuthenticationStrings.of(context).verify_email_page_email_verification_message_start
                : FAuthenticationStrings.of(context).verify_email_page_reset_password_message_start,
            style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
            children: <TextSpan>[
              TextSpan(
                text: email,
                style: context.typography.titleMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: verifyEmailType == VerifyEmailType.emailVerification
                    ? FAuthenticationStrings.of(context).verify_email_page_email_verification_message_end
                    : FAuthenticationStrings.of(context).verify_email_page_reset_password_message_end,
              ),
            ],
          ),
        ),
        content: SafeArea(
          child: Column(
            children: <Widget>[
              if (verifyEmailType == VerifyEmailType.passwordReset)
                SizedBox(
                  width: double.infinity,
                  child: DorButton.filled(
                    text: FAuthenticationStrings.of(context).verify_email_page_reset_password_button_title,
                    onPressed: context.pop,
                  ),
                ),
              Flexible(
                child: Align(
                  alignment: AlignmentDirectional.bottomCenter,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        FAuthenticationStrings.of(context).verify_email_page_email_not_received_label,
                        style: context.typography.bodyLarge.colored(
                          context.colors.neutral.shade20,
                        ),
                      ),
                      Text(
                        FAuthenticationStrings.of(context).verify_email_page_check_spam_label,
                        style: context.typography.bodyLarge.colored(
                          context.colors.neutral.shade20,
                        ),
                      ),
                      Semantics(
                        liveRegion: true,
                        enabled: canResendEmail,
                        child: isLoading
                            ? Padding(
                                padding: EdgeInsets.only(top: context.spacing.s),
                                child: const DorLoader(),
                              )
                            : DorButton.text(
                                text: FAuthenticationStrings.of(context).verify_email_page_resend_button_title,
                                isUnderlined: true,
                                onPressed: onSendEmailAgain,
                                enabled: canResendEmail,
                              ),
                      ),
                      SizedBox(height: context.spacing.xs),
                      Visibility(
                        visible: !canResendEmail,
                        child: Text(
                          FAuthenticationStrings.of(context).verify_email_page_button_send_again_with_delay(
                            refreshCountdownInSeconds,
                          ),
                          style: context.typography.bodySmall.colored(
                            context.colors.neutral.shade20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
