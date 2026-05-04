import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DorTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool hasBackArrow;
  final VoidCallback? onBackArrowPressed;
  final DorTopAppBarTrailingIcon? trailingIcon;
  final bool isDark;

  const DorTopAppBar({
    this.title,
    super.key,
    this.hasBackArrow = false,
    this.onBackArrowPressed,
    this.trailingIcon,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color? iconColor = isDark ? context.colors.neutral.shade100 : null;
    final ColorFilter? iconColorFilter = iconColor != null ? ColorFilter.mode(iconColor, BlendMode.srcIn) : null;
    final Color titleColor = isDark ? context.colors.neutral.shade100 : context.colors.neutral.shade0;

    return AppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
      automaticallyImplyLeading: false,
      leading: Visibility(
        visible: hasBackArrow,
        maintainSize: true,
        maintainAnimation: true,
        maintainState: true,
        child: MergeSemantics(
          child: Semantics(
            label: DesignSystemStrings.of(context).dor_top_app_bar_navigate_before_label,
            child: IconButton(
              icon: SvgPicture.asset(
                Assets.images.svg.icons.navigateBefore,
                excludeFromSemantics: true,
                colorFilter: iconColorFilter,
              ),
              onPressed: onBackArrowPressed,
            ),
          ),
        ),
      ),
      title: title != null
          ? Text(
              title!,
              maxLines: 2,
              style: context.typography.titleSmall.copyWith(color: titleColor),
            )
          : null,
      actions: <Widget>[
        Visibility(
          visible: trailingIcon != null,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: MergeSemantics(
            child: Semantics(
              label: trailingIcon?.semanticsLabel,
              child: IconButton(
                icon: SvgPicture.asset(
                  trailingIcon?.iconName ?? Assets.images.svg.icons.close,
                  colorFilter: iconColorFilter,
                  excludeFromSemantics: true,
                ),
                onPressed: trailingIcon?.onTap,
              ),
            ),
          ),
        ),
        SizedBox(width: context.spacing.xxs),
      ],
      backgroundColor: isDark ? context.colors.primary.shade50 : context.colors.transparent,
      elevation: 0,
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class DorTopAppBarTrailingIcon {
  final String iconName;
  final VoidCallback onTap;
  final String semanticsLabel;

  const DorTopAppBarTrailingIcon({
    required this.iconName,
    required this.onTap,
    required this.semanticsLabel,
  });
}
