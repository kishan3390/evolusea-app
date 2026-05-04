import 'package:app/generated/assets.gen.dart';
import 'package:app/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class UnknownRoutePage extends StatelessWidget {
  const UnknownRoutePage({super.key});

  @override
  Widget build(BuildContext context) => DorScaffold(
    body: Center(
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: context.spacing.sm),
        child: Column(
          children: <Widget>[
            const Spacer(),
            SvgPicture.asset(Assets.images.illustrations.genericErrorPage),
            SizedBox(height: context.spacing.xl),
            Text(
              AppStrings.of(context).generic_error_page_message,
              style: context.typography.headlineMedium
                  .colored(context.colors.neutral.shade0)
                  .copyWith(fontWeight: FontWeight.w400),
            ),
            SizedBox(height: context.spacing.xl),
            SizedBox(
              width: double.infinity,
              child: DorButton.elevated(
                onPressed: () => GoRouter.of(context).goNamed(FAuthenticationRoutes.landing.name),
                text: AppStrings.of(context).generic_error_page_refresh_button_label,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    ),
  );
}
