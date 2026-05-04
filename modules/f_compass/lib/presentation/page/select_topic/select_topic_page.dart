import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/model/topic_extensions.dart';
import 'package:f_compass/presentation/page/select_notes/select_notes_bottom_sheet.dart';
import 'package:f_compass/presentation/page/select_paths/select_paths_bottom_sheet.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_cubit.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_presentation_event.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_state.dart';
import 'package:f_compass/presentation/widgets/compass_error_body.dart';
import 'package:f_compass/presentation/widgets/topic_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class SelectTopicPage extends HookWidget {
  const SelectTopicPage({
    required this.intentionName,
    required this.onGoToChat,
    required this.onGoToAddNewNote,
    required this.onGoToAddNewPath,
    super.key,
  });

  final String intentionName;
  final void Function(BuildContext context, CompassChat chat) onGoToChat;
  final NavigationCallback onGoToAddNewNote;
  final NavigationCallback onGoToAddNewPath;

  @override
  Widget build(BuildContext context) {
    final SelectTopicCubit cubit = useBloc<SelectTopicCubit>();
    final SelectTopicState state = useBlocBuilder(cubit);
    final ValueNotifier<Topic> selectedTopic = useState<Topic>(Topic.openQuestion);
    useOnce(() {
      cubit.logTopicSelected(selectedTopic.value);
    });

    final Intention intention = Intention.values.firstWhere(
      (Intention i) => i.name == intentionName,
      orElse: () => Intention.balance,
    );

    useOnStreamChange(
      cubit.presentation,
      onData: (SelectTopicPresentationEvent event) => switch (event) {
        SelectTopicError() => context.showSnackBar(),
        SelectTopicSuccess(:final CompassChat chat) => onGoToChat(context, chat),
      },
    );

    useOnce(() => cubit.init(DateTime.now()));

    return Scaffold(
      backgroundColor: context.colors.primary.shade50,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: Navigator.of(context).pop,
        title: FCompassStrings.of(context).select_topic_page_title,
        trailingIcon: DorTopAppBarTrailingIcon(
          iconName: Assets.images.svg.icons.close,
          onTap: () => Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst),
          semanticsLabel: DesignSystemStrings.of(context).dor_top_app_bar_close_icon_label,
        ),
        isDark: true,
      ),
      body: DorRoundedContainer(
        child: switch (state) {
          SelectTopicStateError() => CompassErrorBody(onRetry: () => cubit.init(DateTime.now())),
          SelectTopicStateLoading() => const Center(child: DorLoader()),
          SelectTopicStateLoaded() => Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Semantics(
                        header: true,
                        child: Text(
                          FCompassStrings.current.select_topic_page_header,
                          style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
                        ),
                      ),
                      SizedBox(height: context.spacing.m),
                      RadioGroup<Topic>(
                        groupValue: selectedTopic.value,
                        onChanged: (Topic? value) {
                          if (value != null) {
                            cubit.logTopicSelected(value);
                            selectedTopic.value = value;
                          }
                        },
                        child: Column(
                          spacing: context.spacing.xs,
                          children: Topic.values
                              .map(
                                (Topic topic) => TopicListTile(
                                  item: topic.toUiModel(),
                                  onTap: () {
                                    cubit.logTopicSelected(topic);
                                    selectedTopic.value = topic;
                                  },
                                  enabled: switch (topic) {
                                    Topic.quote => true,
                                    Topic.note => state.options.isPersonalNoteAvailable,
                                    Topic.calendarEvent => state.options.isCalendarEventAvailable,
                                    Topic.path => state.options.isPathItemAvailable,
                                    Topic.openQuestion => true,
                                  },
                                  onDisabledActionPressed: () => switch (topic) {
                                    Topic.note => onGoToAddNewNote(context),
                                    Topic.path => onGoToAddNewPath(context),
                                    Topic.calendarEvent || Topic.openQuestion || Topic.quote => null,
                                  },
                                ),
                              )
                              .toList(growable: false),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                top: false,
                left: false,
                right: false,
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: context.spacing.s),
                    child: DorButton.filled(
                      text: switch (selectedTopic.value) {
                        Topic.quote ||
                        Topic.note ||
                        Topic.path => FCompassStrings.current.select_topic_continue_button_text,
                        Topic.calendarEvent ||
                        Topic.openQuestion => FCompassStrings.current.select_topic_start_conversation_button_text,
                      },
                      isLoading: state is SelectTopicStateLoading,
                      onPressed: state is SelectTopicStateLoading
                          ? null
                          : switch (selectedTopic.value) {
                              Topic.note => () => _showSelectNotesBottomSheet(
                                context,
                                cubit,
                                intention,
                                selectedTopic.value,
                              ),
                              Topic.path => () => _showSelectPathsBottomSheet(
                                context,
                                cubit,
                                intention,
                                selectedTopic.value,
                              ),
                              Topic.quote => () => cubit.startConversationAboutQuote(
                                intention,
                                selectedTopic.value,
                              ),
                              Topic.openQuestion => () => cubit.startOpenQuestionConversation(
                                intention,
                                selectedTopic.value,
                              ),
                              Topic.calendarEvent => () => cubit.startConversationAboutCalendarEvent(
                                intention,
                                selectedTopic.value,
                                DateTime.now(),
                              ),
                            },
                    ),
                  ),
                ),
              ),
            ],
          ),
        },
      ),
    );
  }

  void _showSelectNotesBottomSheet(BuildContext context, SelectTopicCubit cubit, Intention intention, Topic topic) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        useRootNavigator: true,
        builder: (BuildContext context) => SelectNotesBottomSheet(
          onNoteSelected: (Note note) => cubit.startConversationAboutNote(
            intention,
            topic,
            note.id,
          ),
        ),
      );

  void _showSelectPathsBottomSheet(BuildContext context, SelectTopicCubit cubit, Intention intention, Topic topic) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        useRootNavigator: true,
        builder: (BuildContext context) => SelectPathsBottomSheet(
          onPathSelected: (UserPath path) => cubit.startConversationAboutPath(
            intention,
            topic,
            path.id,
          ),
        ),
      );
}
