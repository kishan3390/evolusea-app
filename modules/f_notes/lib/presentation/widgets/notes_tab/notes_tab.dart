import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/day_label_wrapper.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_empty_list_placeholder.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_notes/generated/l10n.dart';
import 'package:f_notes/presentation/state_management/go_premium_banner_cubit/note_premium_banner_cubit.dart';
import 'package:f_notes/presentation/state_management/go_premium_banner_cubit/note_premium_banner_state.dart';
import 'package:f_notes/presentation/widgets/notes_tab/cubit/notes_tab_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/presentation/widgets/components/go_premium_banner.dart';

class NotesTab extends HookWidget {
  const NotesTab({
    required this.onAddNewNote,
    required this.onNoteDetailsClicked,
    required this.onGoPremiumPressed,
    super.key,
  });

  final NavigationCallback onAddNewNote;
  final NavigationCallbackWithParams<String> onNoteDetailsClicked;
  final NavigationCallback onGoPremiumPressed;
  @override
  Widget build(BuildContext context) {
    useAutomaticKeepAlive();
    final LanguageProvider languageProvider = context.read<LanguageProvider>();
    final NotesTabCubit cubit = useBloc<NotesTabCubit>();

    final NotePremiumBannerCubit notePremiumBannerCubit = useBloc<NotePremiumBannerCubit>();
    final NotePremiumBannerState notePremiumBannerState = useBlocBuilder(notePremiumBannerCubit);

    useOnce(notePremiumBannerCubit.init);

    return Stack(
      children: <Widget>[
        DorPaginatedPage<NotesTabCubit, Note>(
          title: FNotesStrings.of(context).notes_tab_title,
          titlePadding: EdgeInsetsDirectional.only(
            start: context.spacing.sm,
            end: context.spacing.sm,
            top: context.spacing.xxs,
            bottom: context.spacing.xs,
          ),
          displayItemsCounter: true,
          separatorHeight: context.spacing.m,
          listPadding: EdgeInsetsDirectional.only(
            top: context.spacing.sm,
            start: context.spacing.sm,
            end: context.spacing.sm,
            bottom: context.spacing.xxl + context.spacing.s,
          ),
          blocFactory: () => cubit,
          itemBuilder: (BuildContext context, List<Note> notes, int index) {
            final Note note = notes[index];
            final DateTime currentNoteDate = note.createdAt.startOfDay;
            final DateTime? previousNoteDate = index > 0 ? notes[index - 1].createdAt.startOfDay : null;
            final bool shouldShowDateHeader = currentNoteDate.shouldShowDateHeaderComparedTo(
              previousNoteDate,
              languageProvider.language,
            );

            return DayLabel(
              shouldShowDateHeader: shouldShowDateHeader,
              currentNoteDate: currentNoteDate,
              locale: languageProvider.language,
              child: NoteListTile(
                title: note.mood.toString(),
                icon: note.mood.icon,
                onTap: () => onNoteDetailsClicked(context, note.id),
                secondaryTitle: note.title,
                description: note.description,
              ),
            );
          },
          emptyBuilder: (BuildContext context) => EmptyListPlaceholder(
            title: FNotesStrings.of(context).notes_tab_empty_state_title,
            description: FNotesStrings.of(context).notes_tab_empty_state_description,
            icon: Assets.images.svg.icons.noteEmpty,
            bottomOffset: context.spacing.xxl,
          ),
          fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
          listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
        ),
        Positioned(
          bottom: context.spacing.sm,
          left: 0,
          right: 0,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: switch (notePremiumBannerState) {
              NotePremiumBannerStateAccessGranted() => DorButton.filled(
                onPressed: () => onAddNewNote(context),
                text: FNotesStrings.of(context).notes_tab_add_new_note_button_label,
              ),
              NotePremiumBannerStateAccessDenied() => GoPremiumBanner(onGoPremiumPressed: onGoPremiumPressed),
              NotePremiumBannerStateIdle() => const SizedBox.shrink(),
            },
          ),
        ),
      ],
    );
  }
}
