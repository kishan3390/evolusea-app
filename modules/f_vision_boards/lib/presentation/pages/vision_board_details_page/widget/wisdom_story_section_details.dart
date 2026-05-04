import 'package:design_system/presentation/widgets/components/wisdom_story_item.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/time_to_read_extension.dart';
import 'package:flutter/material.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/widgets/vision_board_item_section.dart';
import 'package:collection/collection.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';

class WisdomStorySectionDetails extends StatelessWidget {
  const WisdomStorySectionDetails({
    required this.wisdomStories,
    required this.onWisdomStoryTap,
  });

  final List<WisdomStory> wisdomStories;
  final NavigationCallbackWithParams<String> onWisdomStoryTap;

  @override
  Widget build(BuildContext context) => VisionBoardItemSection(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
    title: FVisionBoardsStrings.of(context).boards_details_page_wisdom_stories_section_title,
    hideButton: true,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: wisdomStories
                .mapIndexed(
                  (int index, WisdomStory story) => Padding(
                    padding: EdgeInsets.only(
                      right: index < wisdomStories.length - 1 ? context.spacing.xs : 0,
                    ),
                    child: _WisdomStoryListItem(
                      story: story,
                      onTap: () => onWisdomStoryTap(context, story.id),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    ),
  );
}

class _WisdomStoryListItem extends StatelessWidget {
  const _WisdomStoryListItem({
    required this.story,
    required this.onTap,
  });

  final WisdomStory story;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 160,
    child: WisdomStoryItem(
      title: story.title,
      imageUrl: story.imageUrl,
      timeToRead: story.timeToRead.toFormattedString(context),
      onTap: onTap,
    ),
  );
}
