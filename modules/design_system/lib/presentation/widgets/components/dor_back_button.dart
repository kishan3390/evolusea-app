import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

/// A back button widget that follows the application's design system.
///
/// This button displays a back arrow icon and handles navigation.
///
/// The button uses the application's design system for styling, including
/// spacing and colors from the current theme context.
///
class DorBackButton extends StatelessWidget {
  /// Optional callback that is called when the button is pressed.
  ///
  /// If null, the button will use [GoRouter]'s `context.pop()` to navigate back.
  final VoidCallback? onPressed;

  const DorBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final Spacing spacing = context.spacing;

    return IconButton(
      onPressed: onPressed ?? () => context.pop(),
      icon: Padding(
        padding: EdgeInsetsDirectional.all(spacing.xxs),
        child: SvgPicture.asset(
          Assets.images.svg.icons.navigateBefore,
          colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
        ),
      ),
    );
  }
}
