import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:f_home/presentation/page/home_cubit/home_cubit.dart';
import 'package:f_home/presentation/page/home_cubit/home_presentation_event.dart';
import 'package:f_home/presentation/page/home_cubit/home_state.dart';
import 'package:f_home/presentation/util/quotes_fallback.dart';
import 'package:f_home/presentation/widgets/home_go_premium_banner.dart';
import 'package:f_home/presentation/widgets/home_notes_section.dart';
import 'package:f_home/presentation/widgets/home_parallax_appbar.dart';
import 'package:f_home/presentation/widgets/home_paths_section.dart';
import 'package:f_home/presentation/widgets/home_wisdom_stories_section.dart';
import 'package:design_system/presentation/widgets/components/sliver_rounded_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class HomePage extends HookWidget {
  const HomePage({
    required this.fabBuilder,
    required this.onGoToWisdomStories,
    required this.onViewAllQuotesPressed,
    required this.onAddNewNote,
    required this.onNoteDetailsClicked,
    required this.onAddNewPath,
    required this.onPathDetailsClicked,
    required this.onViewAllWisdomStories,
    required this.onWisdomStoryDetailsClicked,
    required this.onGoPremiumPressed,
    super.key,
  });

  final WidgetBuilder fabBuilder;
  final NavigationCallback onGoToWisdomStories;
  final NavigationCallback onViewAllQuotesPressed;
  final NavigationCallback onAddNewNote;
  final NavigationCallbackWithParams<String> onNoteDetailsClicked;
  final NavigationCallback onAddNewPath;
  final NavigationCallbackWithParams<String> onPathDetailsClicked;
  final NavigationCallback onViewAllWisdomStories;
  final NavigationCallbackWithParams<String> onWisdomStoryDetailsClicked;
  final NavigationCallback onGoPremiumPressed;

  @override
  Widget build(BuildContext context) {
    final HomeCubit homeCubit = useBloc<HomeCubit>();
    final HomeState state = useBlocBuilder(homeCubit);

    /// Track if the user is currently sharing to avoid refreshing while sharing
    /// system dialogs are closing
    final ValueNotifier<bool> isSharing = useState<bool>(false);
    final ValueNotifier<DateTime> refreshDate = useState<DateTime>(DateTime.now());

    useOnStreamChange(
      homeCubit.presentation,
      onData: (HomePresentationEvent event) => _listener(
        event,
        context,
      ),
    );

    useOnce(() => homeCubit.init());

    // Add observer for app lifecycle changes
    useEffect(() {
      final _LifecycleObserver observer = _LifecycleObserver(
        onResume: () {
          if (!isSharing.value && !refreshDate.value.isSameDate(DateTime.now())) {
            refreshDate.value = DateTime.now();
            homeCubit.refresh();
          }
          isSharing.value = false;
        },
      );
      WidgetsBinding.instance.addObserver(observer);
      return () => WidgetsBinding.instance.removeObserver(observer);
    }, <Object?>[]);

    return Scaffold(
      backgroundColor: context.colors.neutral.shade90,
      floatingActionButton: fabBuilder(context),
      body: switch (state) {
        HomeStateLoading() => const Center(
          child: DorLoader(),
        ),
        HomeStateError() => CustomScrollView(
          slivers: <Widget>[
            HomeParallaxAppBar(
              quoteText: FHomeStrings.of(context).getQuotesFallbackText(),
              onViewAllQuotesPressed: () => onViewAllQuotesPressed(context),
              onShareQuotePressed: () {
                isSharing.value = true;
                homeCubit.shareQuote(FHomeStrings.of(context).getQuotesFallbackText());
              },
              canAccessAllQuotes: false,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(context.spacing.sm),
                child: DorErrorBox(
                  onRetryPressed: () => homeCubit.init(),
                ),
              ),
            ),
          ],
        ),
        HomeStateLoaded(quote: final DailyQuote? quote, isPremium: final bool isPremium) => CustomScrollView(
          physics: const ClampingScrollPhysics(),
          slivers: <Widget>[
            HomeParallaxAppBar(
              quoteText: quote?.content ?? FHomeStrings.of(context).getQuotesFallbackText(),
              onViewAllQuotesPressed: () => onViewAllQuotesPressed(context),
              onShareQuotePressed: () {
                isSharing.value = true;
                homeCubit.shareQuote(FHomeStrings.of(context).getQuotesFallbackText());
              },
              canAccessAllQuotes: isPremium,
            ),
            const SliverToBoxAdapter(
              child: SliverRoundedDivider(),
            ),
            SliverToBoxAdapter(
              child: HomePathsSection(
                paths: state.paths,
                onPathPressed: (String pathId) => onPathDetailsClicked(context, pathId),
                onCompletePressed: (String pathId) => homeCubit.completePath(pathId: pathId),
                onRestorePressed: (String pathId) => homeCubit.restorePath(pathId: pathId),
                onAddPath: () => onAddNewPath(context),
              ),
            ),
            if (!isPremium)
              SliverToBoxAdapter(
                child: HomeGoPremiumBanner(onGoPremiumPressed: onGoPremiumPressed),
              ),
            SliverToBoxAdapter(
              child: HomeNotesSection(
                notes: state.notes,
                onNotePressed: (String noteId) => onNoteDetailsClicked(context, noteId),
                onAddNote: () => onAddNewNote(context),
              ),
            ),
            SliverToBoxAdapter(
              child: HomeWisdomStoriesSection(
                stories: state.wisdomStories,
                onStoryPressed: (String storyId) => onWisdomStoryDetailsClicked(context, storyId),
                onViewAllStories: () => onViewAllWisdomStories(context),
              ),
            ),
          ],
        ),
      },
    );
  }

  void _listener(HomePresentationEvent event, BuildContext context) => switch (event) {
    HomeFailedToShareEvent() => ScaffoldMessenger.of(context).showDorSnackBar(
      context: context,
      text: FHomeStrings.of(context).home_failed_to_share_snackbar,
    ),
    HomePathCompletionErrorEvent() => context.showSnackBar(
      message: FHomeStrings.of(context).home_path_completion_error_snackbar,
    ),
    HomePathRestorationErrorEvent() => context.showSnackBar(
      message: FHomeStrings.of(context).home_path_restoration_error_snackbar,
    ),
  };
}

class _LifecycleObserver extends WidgetsBindingObserver {
  final VoidCallback onResume;

  _LifecycleObserver({required this.onResume});

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      onResume();
    }
  }
}
