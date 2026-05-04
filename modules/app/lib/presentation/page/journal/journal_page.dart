import 'package:app/generated/assets.gen.dart';
import 'package:app/generated/l10n.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/generated/assets.gen.dart' as design_system_assets;

import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';

class JournalPage extends HookWidget {
  const JournalPage({
    required this.tabsContent,
  });

  final List<Widget> tabsContent;

  @override
  Widget build(BuildContext context) {
    final TabController tabController = useTabController(initialLength: 2);
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    useOnce(() => analyticsService.logEvent(event: AnalyticsEventTypes.journalPageViewed));

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Column(
      children: <Widget>[
        Semantics(
          header: true,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.colors.primary.shade40,
              image: DecorationImage(
                image: AssetImage(Assets.images.illustrations.backgroundLines.path),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: context.spacing.sm,
                right: context.spacing.sm,
                bottom: context.spacing.sm,
                top: MediaQuery.paddingOf(context).top + context.spacing.ml,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  SvgPicture.asset(
                    width: 48,
                    height: 48,
                    design_system_assets.Assets.images.svg.icons.menuBook,
                    colorFilter: ColorFilter.mode(
                      context.colors.tertiary.shade99,
                      BlendMode.srcIn,
                    ),
                    excludeFromSemantics: true,
                  ),
                  SizedBox(height: context.spacing.xs),
                  Text(
                    AppStrings.of(context).journal_page_title,
                    style: context.typography.titleLarge.colored(context.colors.neutral.shade100),
                  ),
                  SizedBox(height: context.spacing.ml),
                  _JournalTabBar(tabController: tabController),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.primary.shade40,
            ),
            child: DorRoundedContainer(
              padding: EdgeInsets.only(top: context.spacing.sm),
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: tabController,
                children: tabsContent,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _JournalTabBar extends StatelessWidget {
  const _JournalTabBar({
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(context.spacing.xxs),
    decoration: BoxDecoration(
      color: context.colors.primary.shade20,
      borderRadius: BorderRadius.circular(
        context.designSystem.radiusFull,
      ),
    ),
    child: TabBar(
      controller: tabController,
      dividerColor: Colors.transparent,
      tabs: <Widget>[
        Tab(
          height: 40,
          text: AppStrings.of(context).journal_page_notes_tab_label,
        ),
        Tab(
          text: AppStrings.of(context).journal_page_paths_tab_label,
          height: 40,
        ),
      ],
      labelStyle: context.typography.labelLarge.colored(
        context.colors.neutral.shade0,
      ),
      unselectedLabelStyle: context.typography.labelLarge.colored(
        context.colors.neutral.shade95,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: context.colors.neutral.shade100,
        borderRadius: BorderRadius.circular(
          context.designSystem.radiusFull,
        ),
      ),
    ),
  );
}
