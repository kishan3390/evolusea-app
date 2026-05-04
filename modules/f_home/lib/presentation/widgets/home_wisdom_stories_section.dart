import 'package:collection/collection.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/wisdom_story_item.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/time_to_read_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:flutter/material.dart';

class HomeWisdomStoriesSection extends StatelessWidget {
  const HomeWisdomStoriesSection({
    required List<WisdomStory> stories,
    required void Function(String) onStoryPressed,
    required VoidCallback onViewAllStories,
    super.key,
  }) : _stories = stories,
       _onStoryPressed = onStoryPressed,
       _onViewAllStories = onViewAllStories;

  final List<WisdomStory> _stories;
  final void Function(String) _onStoryPressed;
  final VoidCallback _onViewAllStories;

  @override
  Widget build(BuildContext context) => _stories.isNotEmpty
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.spacing.sm,
                context.spacing.sm,
                context.spacing.sm,
                context.spacing.s,
              ),
              child: Text(
                FHomeStrings.of(context).home_wisdom_stories_widget_header,
                style: context.typography.titleSmall.colored(context.colors.neutral.shade0),
              ),
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _stories
                      .mapIndexed(
                        (int index, WisdomStory story) => Padding(
                          padding: EdgeInsets.only(right: index < _stories.length - 1 ? context.spacing.xs : 0),
                          child: SizedBox(
                            width: 160,
                            child: WisdomStoryItem(
                              title: story.title,
                              imageUrl: story.imageUrl,
                              timeToRead: story.timeToRead.toFormattedString(context),
                              onTap: () => _onStoryPressed(story.id),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.fromLTRB(
                context.spacing.sm,
                context.spacing.s,
                context.spacing.sm,
                context.spacing.m,
              ),
              child: DorButton.outlined(
                text: FHomeStrings.of(context).home_wisdom_stories_widget_view_all_button,
                onPressed: _onViewAllStories,
              ),
            ),
          ],
        )
      : const SizedBox.shrink();
}
