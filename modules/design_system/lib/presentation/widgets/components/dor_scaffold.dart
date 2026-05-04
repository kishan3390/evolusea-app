import 'package:design_system/presentation/widgets/components/dor_back_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A base scaffold widget that provides a consistent layout with just an app bar for pages that are not subpages.
///
/// The scaffold automatically includes a back button in the app bar to navigate back to the previous page.
class DorScaffold extends StatelessWidget {
  /// The main content of the scaffold.
  final Widget body;

  /// Whether to show the app bar.
  final bool showAppBar;

  /// The callback to be called when the back button is pressed.
  /// If not provided, the default behavior is to navigate back to the previous page.
  final VoidCallback? onBackButtonPressed;

  /// Whether to hide the back button in the app bar.
  /// Default is false.
  final bool hideBackButton;

  /// The app bar widget to be displayed at the top of the scaffold in case if more custom AppBar is needed.
  final PreferredSizeWidget? appBar;

  /// The bottom navigation bar widget to be displayed at the bottom of the scaffold.
  final Widget? bottomNavigationBar;

  const DorScaffold({
    required this.body,
    this.hideBackButton = false,
    this.showAppBar = false,
    this.onBackButtonPressed,
    this.appBar,
    this.bottomNavigationBar,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.neutral,
    appBar: showAppBar
        ? appBar ??
              AppBar(
                backgroundColor: context.colors.neutral,
                automaticallyImplyLeading: !hideBackButton,
                leading: hideBackButton ? null : DorBackButton(onPressed: onBackButtonPressed),
                systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarBrightness: Brightness.light,
                  statusBarIconBrightness: Brightness.dark,
                ),
              )
        : null,
    body: body,
    bottomNavigationBar: bottomNavigationBar,
  );
}
