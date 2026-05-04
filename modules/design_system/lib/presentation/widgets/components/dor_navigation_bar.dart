import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DorNavigationBar extends StatelessWidget {
  final ValueNotifier<int> selectedIndex;
  final StatefulNavigationShell navigationShell;
  final List<NavigationDestination> destinations;

  const DorNavigationBar({
    required this.selectedIndex,
    required this.navigationShell,
    required this.destinations,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(context.designSystem.dorNavigationBarBorderRadius),
          topRight: Radius.circular(context.designSystem.dorNavigationBarBorderRadius),
        ),
        border: BoxBorder.fromLTRB(
          top: BorderSide(color: context.colors.secondary.shade40, width: 1),
          left: BorderSide(color: context.colors.secondary.shade40, width: 1),
          right: BorderSide(color: context.colors.secondary.shade40, width: 1),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          context.designSystem.dorNavigationBarBorderRadius,
        ),
        child: Theme(
          data: themeData.copyWith(
            navigationBarTheme: themeData.navigationBarTheme.copyWith(
              labelTextStyle: WidgetStateProperty.resolveWith(
                (Set<WidgetState> states) => context.typography.labelMedium.colored(context.colors.primary.shade20),
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: selectedIndex.value,
            backgroundColor: context.colors.neutral.shade99,
            indicatorColor: context.colors.primary,
            overlayColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
              if (states.contains(WidgetState.selected)) {
                if (<WidgetState>[WidgetState.focused, WidgetState.pressed].any(states.contains)) {
                  return context.colors.primary.withValues(alpha: 0.16);
                }
                return context.colors.primary;
              } else {
                if (<WidgetState>[WidgetState.focused, WidgetState.pressed].any(states.contains)) {
                  return context.colors.secondary.withValues(alpha: 0.16);
                }
                return Colors.transparent;
              }
            }),
            onDestinationSelected: (int index) {
              selectedIndex.value = index;
              navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
            },
            destinations: destinations,
          ),
        ),
      ),
    );
  }
}
