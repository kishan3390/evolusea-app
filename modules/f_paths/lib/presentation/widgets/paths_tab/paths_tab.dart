import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_paths/generated/l10n.dart';
import 'package:f_paths/presentation/state_management/go_premium_banner_cubit/path_premium_banner_cubit.dart';
import 'package:f_paths/presentation/state_management/go_premium_banner_cubit/path_premium_banner_state.dart';
import 'package:f_paths/presentation/widgets/paths_tab/cubit/paths_tab_presentation_event.dart';
import 'package:flutter/widgets.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:f_paths/presentation/widgets/paths_tab/cubit/paths_tab_cubit.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/presentation/widgets/components/dor_empty_list_placeholder.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:relative_time/relative_time.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/presentation/widgets/components/go_premium_banner.dart';
import 'package:intl/intl.dart';

class PathsTab extends HookWidget {
  const PathsTab({
    required this.onAddNewPath,
    required this.onPathDetails,
    required this.onGoPremiumPressed,
    super.key,
  });

  final NavigationCallback onAddNewPath;
  final NavigationCallbackWithParams<String> onPathDetails;
  final NavigationCallback onGoPremiumPressed;

  @override
  Widget build(BuildContext context) {
    useAutomaticKeepAlive();
    final LanguageProvider languageProvider = context.read<LanguageProvider>();
    final PathsTabCubit cubit = useBloc<PathsTabCubit>();

    final PathPremiumBannerCubit pathPremiumBannerCubit = useBloc<PathPremiumBannerCubit>();
    final PathPremiumBannerState pathPremiumBannerState = useBlocBuilder(pathPremiumBannerCubit);

    useOnce(pathPremiumBannerCubit.init);
    useOnStreamChange(cubit.presentation, onData: (PathsTabPresentationEvent event) => _listener(event, context));

    return Stack(
      children: <Widget>[
        DorPaginatedPage<PathsTabCubit, UserPath>(
          title: FPathsStrings.of(context).paths_tab_title,
          titlePadding: EdgeInsetsDirectional.only(
            start: context.spacing.sm,
            end: context.spacing.sm,
            top: context.spacing.xxs,
            bottom: context.spacing.xs,
          ),
          displayItemsCounter: true,
          separatorHeight: context.spacing.xs,
          listPadding: EdgeInsetsDirectional.only(
            top: context.spacing.sm,
            start: context.spacing.sm,
            end: context.spacing.sm,
            bottom: context.spacing.xxl + context.spacing.s,
          ),
          blocFactory: () => cubit,
          itemBuilder: (BuildContext context, List<UserPath> paths, int index) {
            final UserPath path = paths[index];
            final DateTime currentPathDate = path.date.endOfDay;
            final DateTime? previousPathDate = index > 0 ? paths[index - 1].date.endOfDay : null;
            final bool shouldShowDateHeader = currentPathDate.shouldShowDateHeaderComparedTo(
              previousPathDate,
              languageProvider.language,
            );

            return _GroupedPathListTile(
              isFirstItem: index == 0,
              shouldShowDateHeader: shouldShowDateHeader,
              locale: languageProvider.language,
              path: path,
              onTap: () => onPathDetails(context, path.id),
              onCompletePressed: () => cubit.completePath(pathId: path.id),
              onRestorePressed: () => cubit.restorePath(pathId: path.id),
            );
          },
          emptyBuilder: (BuildContext context) => EmptyListPlaceholder(
            title: FPathsStrings.of(context).paths_tab_empty_state_title,
            description: FPathsStrings.of(context).paths_tab_empty_state_description,
            icon: Assets.images.svg.icons.path,
            bottomOffset: context.spacing.xxl,
          ),
          fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
          listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
        ),
        PositionedDirectional(
          bottom: context.spacing.sm,
          start: 0,
          end: 0,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: switch (pathPremiumBannerState) {
              PathPremiumBannerStateAccessGranted() => DorButton.filled(
                onPressed: () => onAddNewPath(context),
                text: FPathsStrings.of(context).paths_tab_add_path_button_label,
              ),
              PathPremiumBannerStateAccessDenied() => GoPremiumBanner(onGoPremiumPressed: onGoPremiumPressed),
              PathPremiumBannerStateIdle() => const SizedBox.shrink(),
            },
          ),
        ),
      ],
    );
  }

  void _listener(PathsTabPresentationEvent event, BuildContext context) => switch (event) {
    PathsTabStatusCompleted() => context.showSnackBar(
      message: FPathsStrings.of(context).paths_tab_status_update_success_message,
    ),
    PathsTabStatusUpdateFailure() => context.showSnackBar(
      message: FPathsStrings.of(context).paths_tab_status_update_failure_message,
    ),
    PathsTabStatusRestored() => context.showSnackBar(
      message: FPathsStrings.of(context).paths_tab_status_update_restore_success_message,
    ),
  };
}

class _GroupedPathListTile extends StatelessWidget {
  const _GroupedPathListTile({
    required this.shouldShowDateHeader,
    required this.locale,
    required this.path,
    required this.onTap,
    required this.isFirstItem,
    required this.onCompletePressed,
    required this.onRestorePressed,
  });

  final bool shouldShowDateHeader;
  final Locale locale;
  final UserPath path;
  final VoidCallback onTap;
  final Future<void> Function() onCompletePressed;
  final Future<void> Function() onRestorePressed;
  final bool isFirstItem;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      if (shouldShowDateHeader)
        Padding(
          padding: EdgeInsetsDirectional.only(
            bottom: context.spacing.xs,
            top: isFirstItem ? 0 : context.spacing.sm,
          ),
          child: Text(
            toBeginningOfSentenceCase(
              path.date.endOfDay.relativeTimeLocale(
                locale,
                timeUnits: <TimeUnit>[TimeUnit.day, TimeUnit.week, TimeUnit.month, TimeUnit.year],
              ),
            ),
            style: context.typography.labelSmall.colored(
              context.colors.neutral.shade20,
            ),
          ),
        ),
      PathListTile(
        title: path.title,
        onTap: onTap,
        status: path.status,
        onCompletePressed: onCompletePressed,
        onRestorePressed: onRestorePressed,
      ),
    ],
  );
}
