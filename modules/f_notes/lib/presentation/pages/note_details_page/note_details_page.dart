import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_notes/generated/l10n.dart';
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_cubit.dart';
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_event.dart';
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_state.dart';
import 'package:f_notes/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip_outlined.dart';
import 'package:intl/intl.dart';
import 'package:relative_time/relative_time.dart';
import 'package:go_router/go_router.dart';

class NoteDetailsPage extends HookWidget {
  const NoteDetailsPage({required this.noteId, required this.popToRouteNameAfterEdit, super.key});

  final String noteId;
  final String? popToRouteNameAfterEdit;

  @override
  Widget build(BuildContext context) {
    final NoteDetailsCubit noteDetailsCubit = useBloc<NoteDetailsCubit>();
    final NoteDetailsState state = useBlocBuilder(noteDetailsCubit);
    final LanguageProvider languageProvider = context.read<LanguageProvider>();

    useOnStreamChange(
      noteDetailsCubit.presentation,
      onData: (NoteDetailsPresentationEvent event) => _listener(noteDetailsCubit, event, context),
    );

    useOnce(() => noteDetailsCubit.init(noteId: noteId));
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: context.colors.neutral.shade90,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
        trailingIcon: state is! NoteDetailsStateLoaded
            ? null
            : DorTopAppBarTrailingIcon(
                iconName: Assets.images.svg.icons.delete,
                onTap: () => _showDeleteNoteDialog(
                  context,
                  noteDetailsCubit.deleteNote,
                ),
                semanticsLabel: FNotesStrings.of(context).note_details_page_delete_note_button_semantics_label,
              ),
      ),
      body: SafeArea(
        top: false,
        child: Stack(
          children: <Widget>[
            PositionedDirectional(
              top: 0,
              start: 0,
              end: 0,
              child: Container(
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: <Color>[
                      context.colors.primary.shade95,
                      context.colors.neutral.shade90,
                    ],
                  ),
                ),
              ),
            ),
            switch (state) {
              NoteDetailsStateLoading() => const Center(
                child: DorLoader(),
              ),
              NoteDetailsStateError() => DorErrorBox(
                onRetryPressed: () => noteDetailsCubit.init(noteId: noteId),
              ),
              NoteDetailsStateLoaded(note: final Note note) => PositionedDirectional(
                top: MediaQuery.paddingOf(context).top + kToolbarHeight,
                start: 0,
                end: 0,
                bottom: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                  child: Column(
                    children: <Widget>[
                      SizedBox(height: context.spacing.s),
                      Text(
                        note.title,
                        style: context.typography.titleLarge,
                      ),
                      SizedBox(height: context.spacing.s),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          DorIconChip(
                            icon: note.mood.icon,
                            title: note.mood.toString(),
                            iconColor: context.colors.secondary.shade40,
                          ),
                          SizedBox(width: context.spacing.xs),
                          DorIconChipOutlined(
                            icon: Assets.images.svg.icons.today,
                            title: toBeginningOfSentenceCase(
                              note.createdAt.startOfDay.relativeTimeLocale(
                                languageProvider.language,
                                timeUnits: <TimeUnit>[TimeUnit.day, TimeUnit.week, TimeUnit.month, TimeUnit.year],
                              ),
                            ),
                          ),
                        ],
                      ),

                      if (note.description != null)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: context.spacing.xxl),
                            child: SingleChildScrollView(
                              child: Text(
                                note.description!,
                                style: context.typography.bodyLarge.colored(
                                  context.colors.neutral.shade20,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ),
                        )
                      else
                        const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                        width: double.infinity,
                        child: DorButton.outlined(
                          text: FNotesStrings.of(context).note_details_page_edit_note_button_label,
                          //Didn't use callback since it cannot be passed as path parameter, so push notification redirect will unable editing the note
                          onPressed: () => context.pushNamed(
                            FNotesRoutes.addNewNote.name,
                            extra: note,
                            queryParameters: <String, String?>{
                              'popToRouteName': popToRouteNameAfterEdit ?? null,
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            },
          ],
        ),
      ),
    );
  }

  void _showDeleteNoteDialog(BuildContext context, Future<void> Function() onDelete) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => _DeleteNoteWidget(onDelete: onDelete),
    );
  }

  void _listener(NoteDetailsCubit noteDetailsCubit, NoteDetailsPresentationEvent event, BuildContext context) {
    switch (event) {
      case NoteDeleted():
        context.showSnackBar(
          message: FNotesStrings.of(context).note_delete_snackbar_message,
        );
        Navigator.of(context).popUntil(
          (Route<dynamic> route) =>
              popToRouteNameAfterEdit != null ? route.settings.name == popToRouteNameAfterEdit : route.isFirst,
        );
      case NoteDeleteError():
        context.showSnackBar(
          message: FNotesStrings.of(context).note_delete_error_snackbar_message,
        );
    }
  }
}

class _DeleteNoteWidget extends HookWidget {
  const _DeleteNoteWidget({
    required this.onDelete,
  });

  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState(false);
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    useOnce(() => analyticsService.logEvent(event: AnalyticsEventTypes.noteDeleteInitiated));
    return DorDialog(
      titleIcon: Assets.images.svg.icons.noteDelete,
      title: FNotesStrings.of(context).note_details_page_delete_note_dialog_title,
      message: FNotesStrings.of(context).note_details_page_delete_note_dialog_message,
      actions: <DorDialogAction>[
        DorDialogAction(
          onPressed: Navigator.of(context).pop,
          label: FNotesStrings.of(context).note_details_page_delete_note_dialog_action_cancel,
          enabled: !isLoading.value,
        ),
        DorDialogAction(
          isLoading: isLoading.value,
          onPressed: () async {
            isLoading.value = true;
            await onDelete();
            isLoading.value = false;
            Navigator.of(context).pop();
          },
          label: FNotesStrings.of(context).note_details_page_delete_note_dialog_action_discard,
        ),
      ],
    );
  }
}
