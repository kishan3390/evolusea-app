import 'package:design_system/presentation/widgets/components/dor_back_button.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// A scaffold widget that provides a consistent subpage layout with an optional title, subtitle, and customizable
/// content.
///
/// The scaffold automatically includes a back button in the app bar to navigate back to the previous page.
///
/// The [content] is put inside a scrollable [ListView], so if you need to put a scrollable widget inside the content,
/// make sure your scroll controller is not set as a primary scroll.

class DorSubpageScaffold extends StatelessWidget {
  /// The title of the subpage.
  ///
  /// If provided, the title will be displayed at the top of the subpage.
  /// Can be multiline.
  final String? title;

  /// The subtitle of the subpage.
  ///
  /// If provided, the subtitle will be displayed below the title.
  /// Can be multiline.
  final String? subtitle;

  /// The subtitle of the subpage as a RichText widget.
  /// If provided, the subtitleRichText will be displayed below the title.
  final RichText? subtitleRichText;

  /// The main content of the subpage.
  ///
  /// This widget will be displayed in the main content area of the subpage.
  /// It's put inside a scrollable [ListView], so if you need to put a scrollable widget inside the content,
  /// make sure your scroll controller is not set as a primary scroll.
  final Widget content;

  /// The padding for the content area.
  ///
  /// If not provided, a default padding will be applied.
  final EdgeInsetsDirectional? contentPadding;

  /// Whether to hide the back button in the app bar.
  /// Default is false.
  final bool hideBackButton;

  /// The callback to be called when the back button is pressed.
  /// If not provided, the default behavior is to navigate back to the previous page.
  final VoidCallback? onBackButtonPressed;

  /// Whether the content should be scrollable.
  /// If set to false, the content will be displayed in a column.
  /// Default is true.
  final bool scrollable;

  /// The app bar to be displayed.
  /// If not provided, a default app bar will be displayed.
  final AppBar? appBar;

  /// The padding for the scaffold.
  final EdgeInsetsDirectional? scaffoldPadding;

  const DorSubpageScaffold({
    required this.content,
    super.key,
    this.title,
    this.subtitle,
    this.contentPadding,
    this.scaffoldPadding,
    this.hideBackButton = false,
    this.onBackButtonPressed,
    this.scrollable = true,
    this.subtitleRichText,
    this.appBar,
  }) : assert(
         subtitle == null || subtitleRichText == null,
         "subtitle and subtitleRichText can't be passed at the same time",
       );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.neutral,
    appBar:
        appBar ??
        AppBar(
          backgroundColor: context.colors.neutral,
          automaticallyImplyLeading: !hideBackButton,
          leading: hideBackButton ? null : DorBackButton(onPressed: onBackButtonPressed),
        ),
    body: scrollable
        ? ListView(children: _buildContent(context))
        : Column(crossAxisAlignment: CrossAxisAlignment.start, children: _buildContent(context)),
  );

  List<Widget> _buildContent(BuildContext context) {
    final AppColors colors = context.colors;
    final AppTypography typography = context.typography;
    final Spacing spacing = context.spacing;
    final EdgeInsetsDirectional padding = scaffoldPadding ?? EdgeInsetsDirectional.symmetric(horizontal: spacing.sm);
    return <Widget>[
      SizedBox(height: spacing.sm),
      if (title != null)
        Padding(
          padding: padding,
          child: Text(title!, style: typography.titleLarge.colored(colors.neutral.shade0)),
        ),
      if (title != null) SizedBox(height: spacing.sm),
      if (subtitle != null || subtitleRichText != null)
        Padding(
          padding: padding,
          child: subtitle != null
              ? Text(subtitle!, style: typography.bodyLarge.colored(colors.neutral.shade20))
              : subtitleRichText,
        ),
      SizedBox(height: spacing.ml),
      if (scrollable)
        Padding(padding: contentPadding ?? padding, child: content)
      else
        Flexible(
          child: Padding(padding: contentPadding ?? padding, child: content),
        ),
    ];
  }
}
