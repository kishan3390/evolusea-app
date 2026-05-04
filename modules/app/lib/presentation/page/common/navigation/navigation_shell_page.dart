import 'package:app/routing/shell_branch_data.dart';
import 'package:collection/collection.dart';
import 'package:design_system/presentation/widgets/components/dor_navigation_bar.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

const Duration pageTransitionDuration = Duration(milliseconds: 300);

class NavigationShellPage extends HookWidget {
  final List<Widget> children;
  final StatefulNavigationShell navigationShell;

  const NavigationShellPage({required this.children, required this.navigationShell, super.key});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> selectedIndex = useState<int>(navigationShell.currentIndex);
    useValueChanged(navigationShell.currentIndex, (_, _) => selectedIndex.value = navigationShell.currentIndex);
    return DorScaffold(
      body: AnimatedBranchContainer(currentIndex: navigationShell.currentIndex, children: children),
      bottomNavigationBar: DorNavigationBar(
        selectedIndex: selectedIndex,
        navigationShell: navigationShell,
        destinations: navigationShell.route.branches
            .map((StatefulShellBranch e) {
              final ShellBranchData branchData = ShellBranchData.getBranchByNavigatorKey(e.navigatorKey);
              return NavigationDestination(
                icon: SvgPicture.asset(
                  branchData.icon,
                  colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
                ),
                selectedIcon: SvgPicture.asset(
                  branchData.icon,
                  colorFilter: ColorFilter.mode(context.colors.neutral.shade100, BlendMode.srcIn),
                ),
                label: branchData.getLabel(context),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class AnimatedBranchContainer extends StatelessWidget {
  final int currentIndex;
  final List<Widget> children;

  const AnimatedBranchContainer({required this.children, required this.currentIndex, super.key});

  @override
  Widget build(BuildContext context) => Stack(
    children: children
        .mapIndexed(
          (int index, Widget subpage) => AnimatedSlide(
            curve: Curves.easeInOut,
            duration: pageTransitionDuration,
            offset: index == currentIndex
                ? Offset.zero
                : (index < currentIndex ? const Offset(-1, 0) : const Offset(1, 0)),
            child: _branchNavigatorWrapper(index, subpage),
          ),
        )
        .toList(growable: false),
  );

  Widget _branchNavigatorWrapper(int index, Widget subpage) => IgnorePointer(
    ignoring: index != currentIndex,
    child: TickerMode(enabled: index == currentIndex, child: subpage),
  );
}
