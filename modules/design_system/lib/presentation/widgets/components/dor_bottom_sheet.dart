import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A custom DoR wrapper for a bottom sheet, matching design system.
///
/// The `DorBottomSheet` class provides a standardized way to display a bottom sheet
/// with a title and a customizable child widget.
class DorBottomSheet extends StatelessWidget {
  /// The title displayed at the top of the bottom sheet.
  final String? title;

  /// The content of the bottom sheet. This widget is displayed below the title.
  final Widget child;

  /// Creates a `DorBottomSheet` with the given [title] and [child].
  ///
  /// Both [title] and [child] are required.
  const DorBottomSheet({required this.child, this.title, super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.neutral,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(context.designSystem.radiusM),
        topRight: Radius.circular(context.designSystem.radiusM),
      ),
    ),
    child: SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: context.spacing.sm,
                end: context.spacing.s,
                top: context.spacing.sm,
              ),
              child: Row(
                mainAxisAlignment: title != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                children: <Widget>[
                  if (title != null) Text(title!, style: context.typography.titleLarge),
                  DorIconButton.standard(
                    icon: Assets.images.svg.icons.close,
                    iconColor: context.colors.primary.shade20,
                    onPressed: context.pop,
                  ),
                ],
              ),
            ),
            Flexible(child: child),
          ],
        ),
      ),
    ),
  );
}
