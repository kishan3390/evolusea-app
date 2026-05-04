import 'package:core/utils/hooks/use_once.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:design_system/presentation/widgets/components/dor_cached_image.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_cubit.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class WisdomStoriesDetailPage extends HookWidget {
  const WisdomStoriesDetailPage({required this.storyId, super.key});

  final String storyId;

  @override
  Widget build(BuildContext context) {
    final WisdomStoriesDetailCubit wisdomStoriesDetailCubit = useBloc<WisdomStoriesDetailCubit>();
    final WisdomStoriesDetailState state = useBlocBuilder(
      wisdomStoriesDetailCubit,
    );

    useOnce(() => wisdomStoriesDetailCubit.init(storyId: storyId));

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: context.colors.neutral.shade90,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
      ),
      body: switch (state) {
        WisdomStoriesDetailStateLoading() => const Center(
          child: DorLoader(),
        ),
        WisdomStoriesDetailStateError() => DorErrorBox(
          onRetryPressed: () => wisdomStoriesDetailCubit.init(storyId: storyId),
        ),
        WisdomStoriesDetailStateLoaded(
          wisdomStory: final WisdomStoryDetail wisdomStory,
        ) =>
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DorCachedImage(
                imageUrl: wisdomStory.imageUrl,
                height: MediaQuery.of(context).size.height / 3,
                fit: BoxFit.cover,
              ),
              Expanded(
                child: Transform(
                  transform: Matrix4.translationValues(0, -context.spacing.s, 0),
                  child: DorRoundedContainer(
                    backgroundColor: context.colors.neutral,
                    padding: EdgeInsets.fromLTRB(
                      context.spacing.sm,
                      context.spacing.m,
                      context.spacing.sm,
                      context.spacing.zero,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: context.spacing.m,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            wisdomStory.title,
                            style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
                          ),

                          Text(
                            wisdomStory.content,
                            style: context.typography.bodyLarge.colored(
                              context.colors.neutral.shade20,
                            ),
                          ),
                          const SizedBox.shrink(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
      },
    );
  }
}
