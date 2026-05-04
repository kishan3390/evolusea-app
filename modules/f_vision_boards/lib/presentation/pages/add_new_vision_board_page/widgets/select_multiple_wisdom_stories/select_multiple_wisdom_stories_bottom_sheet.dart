import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_checkbox.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/wisdom_story_item.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_grid_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/time_to_read_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_wisdom_stories/cubit/select_multiple_wisdom_stories_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class SelectMultipleWisdomStoriesBottomSheet extends HookWidget {
  const SelectMultipleWisdomStoriesBottomSheet({
    required this.onWisdomStoriesSelected,
    required this.previouslySelectedWisdomStories,
    super.key,
  });

  final ValueSetter<List<WisdomStory>> onWisdomStoriesSelected;
  final List<WisdomStory> previouslySelectedWisdomStories;

  @override
  Widget build(BuildContext context) {
    final SelectMultipleWisdomStoriesCubit cubit = useBloc<SelectMultipleWisdomStoriesCubit>();

    final ValueNotifier<Set<WisdomStory>> selectedWisdomStories = useState<Set<WisdomStory>>(
      previouslySelectedWisdomStories.toSet(),
    );
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    void toggleWisdomStorySelection(WisdomStory story) {
      final Set<WisdomStory> updated = Set<WisdomStory>.from(selectedWisdomStories.value);
      if (updated.contains(story)) {
        updated.remove(story);
      } else {
        updated.add(story);
      }
      selectedWisdomStories.value = updated;
    }

    void clearAll() {
      selectedWisdomStories.value = <WisdomStory>{};
    }

    Future<void> confirmSelection() async {
      isLoading.value = true;
      try {
        unawaited(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardWisdomStoriesSelected,
          ),
        );
        onWisdomStoriesSelected(selectedWisdomStories.value.toList());
        Navigator.of(context).pop();
      } finally {
        isLoading.value = false;
      }
    }

    return DorBottomSheet(
      title: strings.select_multiple_wisdom_stories_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: DorPaginatedGridPage<SelectMultipleWisdomStoriesCubit, WisdomStory>(
              displayItemsCounter: false,
              mainAxisSpacing: context.spacing.s,
              crossAxisSpacing: context.spacing.xs,
              listPadding: EdgeInsetsDirectional.only(
                top: context.spacing.sm,
                start: context.spacing.sm,
                end: context.spacing.sm,
                bottom: context.spacing.xxl + context.spacing.s,
              ),
              blocFactory: () => cubit,
              itemBuilder: (BuildContext context, List<WisdomStory> stories, int index) {
                if (index >= stories.length) {
                  return const SizedBox.shrink();
                }

                final WisdomStory story = stories[index];

                return _SelectableWisdomStoryTile(
                  story: story,
                  checked: selectedWisdomStories.value
                      .where((WisdomStory selectedStory) => selectedStory.id == story.id)
                      .isNotEmpty,
                  enabled: !isLoading.value,
                  onTap: () => toggleWisdomStorySelection(story),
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
                        strings.select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix,
                        style: context.typography.bodyMedium.colored(
                          context.colors.neutral.shade30,
                        ),
                      ),
                      Text(
                        strings.select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix(
                          selectedWisdomStories.value.length,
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
                        text: strings.select_multiple_wisdom_stories_bottom_sheet_clear_all,
                        enabled: selectedWisdomStories.value.isNotEmpty,
                        onPressed: clearAll,
                      ),
                    ),
                    SizedBox(width: context.spacing.s),
                    Expanded(
                      child: DorButton.elevated(
                        text: strings.select_multiple_wisdom_stories_bottom_sheet_confirm,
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

class _SelectableWisdomStoryTile extends StatelessWidget {
  const _SelectableWisdomStoryTile({
    required this.checked,
    required this.enabled,
    required this.story,
    required this.onTap,
  });

  final WisdomStory story;
  final VoidCallback onTap;
  final bool enabled;
  final bool checked;

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      WisdomStoryItem(
        title: story.title,
        imageUrl: story.imageUrl,
        timeToRead: story.timeToRead.toFormattedString(context),
        onTap: enabled ? onTap : () {},
      ),
      Positioned(
        top: context.spacing.xs,
        right: context.spacing.xs,
        child: DorCheckbox(
          uncheckedFillColor: context.colors.neutral.shade100,
          isChecked: checked,
          onChanged: (_) => onTap(),
          isDisabled: !enabled,
        ),
      ),
    ],
  );
}
