import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// It's added instead of Rounded box in stack For Sliver widgets
/// due to sliver anty-aliasing issues.
/// https://github.com/flutter/flutter/issues/14288
/// https://github.com/flutter/flutter/issues/37578
/// And the list goes on... to P2/P3 issues. Somewhere in 2100 it might be fixed :)
class SliverRoundedDivider extends StatelessWidget {
  const SliverRoundedDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: context.spacing.sm,
    color: context.colors.primary.shade50,
    child: Container(
      decoration: BoxDecoration(
        color: context.colors.neutral.shade90,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(context.spacing.sm),
          topRight: Radius.circular(context.spacing.sm),
        ),
      ),
    ),
  );
}
