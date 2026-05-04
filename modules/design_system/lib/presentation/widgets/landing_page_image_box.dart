import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/widgets.dart';

class LandingPageImageBox extends StatelessWidget {
  const LandingPageImageBox({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.illustrations.background.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.spacing.xxl),
          child: Assets.images.illustrations.logoBrand.image(),
        ),
      ),
    ),
  );
}
