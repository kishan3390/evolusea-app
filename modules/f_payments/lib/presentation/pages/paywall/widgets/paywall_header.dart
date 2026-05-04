import 'package:flutter/widgets.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_button.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:f_payments/generated/l10n.dart';

class PaywallHeader extends StatelessWidget {
  const PaywallHeader();

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const <double>[0.1, .8],
          colors: <Color>[
            context.colors.primary.shade40,
            context.colors.primary.shade50,
          ],
        ),
        image: DecorationImage(
          image: Assets.images.illustrations.wavesBackgroundImage.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.paddingOf(context).top,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(right: context.spacing.xs),
              child: Align(
                alignment: Alignment.centerRight,
                child: DorIconButton.standard(
                  icon: Assets.images.svg.icons.close,
                  iconColor: context.colors.neutral.shade100,
                  onPressed: Navigator.of(context).pop,
                ),
              ),
            ),
            SizedBox(
              height: context.spacing.m,
            ),
            DorIconChip(
              icon: Assets.images.svg.icons.crystal,
              title: FPaymentsStrings.current.paywall_page_header_chip_label,
              iconColor: context.colors.secondary.shade50,
            ),
            SizedBox(
              height: context.spacing.s,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.m),
              child: Text(
                FPaymentsStrings.current.paywall_page_header_title,
                maxLines: 2,
                style: context.typography.titleMedium.colored(
                  context.colors.neutral.shade100,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: context.spacing.s,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.m),
              child: Text(
                FPaymentsStrings.current.paywall_page_header_description,
                style: context.typography.bodyMedium.colored(
                  context.colors.neutral.shade90,
                ),

                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: context.spacing.l,
            ),
          ],
        ),
      ),
    ),
  );
}
