import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// A customized dialog widget that follows the application's design system.
class DorDialog extends StatelessWidget {
  /// The title displayed at the top of the dialog.
  final String title;

  /// Alignment of the title text.
  /// Defaults to [TextAlign.center].
  final TextAlign? titleTextAlign;

  /// The primary content of the dialog.
  ///
  /// This message is displayed in the body of the dialog, between the
  /// [title] and the [actions].
  final String message;

  /// The set of actions displayed at the bottom of the dialog.
  final List<DorDialogAction> actions;

  final String? titleIcon;

  final Widget? content;

  const DorDialog({
    required this.title,
    required this.message,
    required this.actions,
    this.titleTextAlign,
    this.titleIcon,
    super.key,
    this.content,
  });

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: context.colors.neutral.shade95,
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (titleIcon != null) ...<Widget>[
          SvgPicture.asset(
            titleIcon!,
            width: 48,
            height: 48,
            excludeFromSemantics: true,
          ),
          SizedBox(height: context.spacing.xs),
        ],
        Semantics(
          header: true,
          child: Text(
            title,
            style: context.typography.titleLarge.colored(
              context.colors.neutral.shade0,
            ),
            textAlign: titleTextAlign ?? TextAlign.center,
          ),
        ),
      ],
    ),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            message,
            style: context.typography.bodyMedium.colored(
              context.colors.neutral.shade20,
            ),
          ),
          if (content != null) ...<Widget>[
            SizedBox(height: context.spacing.sm),
            content!,
          ],
        ],
      ),
    ),
    actionsOverflowAlignment: OverflowBarAlignment.center,
    actionsPadding: EdgeInsets.all(context.spacing.sm),
    actions: actions,
  );
}

/// A specialized action button for use within a [DorDialog].
///
/// This widget is designed to be used in the [actions] list of a [DorDialog]
/// to provide users with interactive options.
class DorDialogAction extends StatelessWidget {
  /// The text displayed on the action button.
  final String label;

  /// The callback that is called when the button is tapped.
  final VoidCallback onPressed;

  /// Whether the button is in loading state. If [true], the button is disabled and shows a loading indicator.
  final bool isLoading;

  /// Whether the button is enabled. Defaults to true.
  final bool enabled;

  /// Creates an action button for a [DorDialog].
  const DorDialogAction({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) => DorButton.text(
    enabled: enabled,
    onPressed: onPressed,
    text: label,
    isLoading: isLoading,
  );
}
