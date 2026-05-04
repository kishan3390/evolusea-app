import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_empty_list_placeholder.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_grid_page.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_wisdom_stories/generated/l10n.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories/cubit/wisdom_stories_cubit.dart';
import 'package:design_system/presentation/widgets/components/wisdom_story_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/utils/time_to_read_extension.dart';

class WisdomStoriesPage extends HookWidget {
  final void Function(BuildContext context, String storyId) onWisdomStoryTap;

  const WisdomStoriesPage({
    required this.onWisdomStoryTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final WisdomStoriesCubit cubit = useBloc<WisdomStoriesCubit>();

    final FWisdomStoriesStrings strings = FWisdomStoriesStrings.of(context);

    return Scaffold(
      backgroundColor: context.colors.primary.shade50,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: Navigator.of(context).pop,
        title: strings.wisdom_stories_page_title,
        isDark: true,
      ),
      body: DorRoundedContainer(
        padding: EdgeInsets.zero,
        child: DorPaginatedGridPage<WisdomStoriesCubit, WisdomStory>(
          title: strings.wisdom_stories_page_list_title,
          titlePadding: EdgeInsetsDirectional.only(
            start: context.spacing.sm,
            end: context.spacing.sm,
            top: context.spacing.m,
            bottom: context.spacing.xs,
          ),
          mainAxisSpacing: context.spacing.s,
          crossAxisSpacing: context.spacing.xs,
          listPadding: EdgeInsetsDirectional.only(
            top: context.spacing.sm,
            start: context.spacing.sm,
            end: context.spacing.sm,
            bottom: context.spacing.xxl + context.spacing.s,
          ),
          blocFactory: () => cubit,
          itemBuilder:
              (
                BuildContext context,
                List<WisdomStory> wisdomStories,
                int index,
              ) => WisdomStoryItem(
                title: wisdomStories[index].title,
                imageUrl: wisdomStories[index].imageUrl,
                timeToRead: wisdomStories[index].timeToRead.toFormattedString(context),
                onTap: () => onWisdomStoryTap(context, wisdomStories[index].id),
              ),
          emptyBuilder: (BuildContext context) => EmptyListPlaceholder(
            title: strings.wisdom_stories_page_empty_list_title,
            description: strings.wisdom_stories_page_empty_list_description,
            icon: Assets.images.svg.icons.cancel,
            bottomOffset: context.spacing.xxl,
          ),
          fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
          listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
        ),
      ),
    );
  }
}
