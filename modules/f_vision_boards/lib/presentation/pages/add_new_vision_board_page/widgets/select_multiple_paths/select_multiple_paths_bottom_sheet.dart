import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/components/day_label_wrapper.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_checkbox.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_paths/cubit/select_multiple_paths_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:provider/provider.dart';
import 'package:d_paths/domain/models/user_path.dart';

class SelectMultiplePathsBottomSheet extends HookWidget {
  const SelectMultiplePathsBottomSheet({
    required this.onPathsSelected,
    required this.previouslySelectedPaths,
    super.key,
  });

  final ValueSetter<List<UserPath>> onPathsSelected;
  final List<UserPath> previouslySelectedPaths;

  @override
  Widget build(BuildContext context) {
    final SelectMultiplePathsCubit cubit = useBloc<SelectMultiplePathsCubit>();

    final ValueNotifier<Set<UserPath>> selectedPaths = useState<Set<UserPath>>(
      previouslySelectedPaths.toSet(),
    );
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final LanguageProvider languageProvider = context.read<LanguageProvider>();
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    void togglePathSelection(UserPath path) {
      final Set<UserPath> updated = Set<UserPath>.from(selectedPaths.value);
      if (updated.contains(path)) {
        updated.remove(path);
      } else {
        updated.add(path);
      }
      selectedPaths.value = updated;
    }

    void clearAll() {
      selectedPaths.value = <UserPath>{};
    }

    Future<void> confirmSelection() async {
      isLoading.value = true;
      try {
        unawaited(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardPathsSelected,
          ),
        );
        onPathsSelected(selectedPaths.value.toList());
        Navigator.of(context).pop();
      } finally {
        isLoading.value = false;
      }
    }

    return DorBottomSheet(
      title: strings.select_multiple_paths_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: DorPaginatedPage<SelectMultiplePathsCubit, UserPath>(
              displayItemsCounter: false,
              separatorHeight: context.spacing.xs,
              listPadding: EdgeInsetsDirectional.only(
                top: context.spacing.sm,
                start: context.spacing.sm,
                end: context.spacing.sm,
                bottom: context.spacing.xxl + context.spacing.s,
              ),
              blocFactory: () => cubit,
              itemBuilder: (BuildContext context, List<UserPath> paths, int index) {
                if (index >= paths.length) {
                  return const SizedBox.shrink();
                }

                final UserPath path = paths[index];
                final DateTime currentPathDate = path.date.startOfDay;
                final DateTime? previousPathDate = index > 0 ? paths[index - 1].date.startOfDay : null;
                final bool shouldShowDateHeader = currentPathDate.shouldShowDateHeaderComparedTo(
                  previousPathDate,
                  languageProvider.language,
                );

                return DayLabel(
                  shouldShowDateHeader: shouldShowDateHeader,
                  currentNoteDate: currentPathDate,
                  locale: languageProvider.language,
                  child: _SelectablePathTile(
                    path: path,
                    checked: selectedPaths.value
                        .where((UserPath selectedPath) => selectedPath.id == path.id)
                        .isNotEmpty,
                    enabled: !isLoading.value,
                    onTap: () => togglePathSelection(path),
                  ),
                );
              },
              emptyBuilder: (BuildContext context) => const SizedBox.shrink(),
              fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
              listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: context.colors.neutral.shade0.withValues(alpha: 0.16),
                  width: 1,
                ),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm, vertical: context.spacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(bottom: context.spacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        strings.select_multiple_paths_bottom_sheet_selected_count_prefix,
                        style: context.typography.bodyMedium.colored(
                          context.colors.neutral.shade30,
                        ),
                      ),
                      Text(
                        strings.select_multiple_paths_bottom_sheet_selected_count_suffix(
                          selectedPaths.value.length,
                        ),
                        style: context.typography.labelMedium.colored(
                          context.colors.neutral.shade0,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: DorButton.outlined(
                        text: strings.select_multiple_paths_bottom_sheet_clear_all,
                        enabled: selectedPaths.value.isNotEmpty,
                        onPressed: clearAll,
                      ),
                    ),
                    SizedBox(width: context.spacing.s),
                    Expanded(
                      child: DorButton.elevated(
                        text: strings.select_multiple_paths_bottom_sheet_confirm,
                        enabled: true,
                        isLoading: isLoading.value,
                        onPressed: confirmSelection,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectablePathTile extends StatelessWidget {
  const _SelectablePathTile({
    required this.checked,
    required this.enabled,
    required this.path,
    required this.onTap,
  });

  final UserPath path;
  final VoidCallback onTap;
  final bool enabled;
  final bool checked;

  @override
  Widget build(BuildContext context) => PathListTile(
    title: path.title,
    onTap: onTap,
    status: path.status,
    enabled: enabled,
    checked: checked,
    trailing: DorCheckbox(
      isChecked: checked,
      onChanged: (_) => onTap(),
      isDisabled: !enabled,
    ),
  );
}
