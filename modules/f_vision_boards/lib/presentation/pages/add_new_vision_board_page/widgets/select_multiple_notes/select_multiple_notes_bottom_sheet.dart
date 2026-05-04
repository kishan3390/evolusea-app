import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/components/day_label_wrapper.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_checkbox.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_notes/cubit/select_multiple_notes_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:provider/provider.dart';

class SelectMultipleNotesBottomSheet extends HookWidget {
  const SelectMultipleNotesBottomSheet({
    required this.onNotesSelected,
    required this.previouslySelectedNotes,
    super.key,
  });

  final ValueSetter<List<Note>> onNotesSelected;
  final List<Note> previouslySelectedNotes;

  @override
  Widget build(BuildContext context) {
    final SelectMultipleNotesCubit cubit = useBloc<SelectMultipleNotesCubit>();

    final ValueNotifier<Set<Note>> selectedNotes = useState<Set<Note>>(
      previouslySelectedNotes.toSet(),
    );
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final LanguageProvider languageProvider = context.read<LanguageProvider>();
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    void toggleNoteSelection(Note note) {
      final Set<Note> updated = Set<Note>.from(selectedNotes.value);
      if (updated.contains(note)) {
        updated.remove(note);
      } else {
        updated.add(note);
      }
      selectedNotes.value = updated;
    }

    void clearAll() {
      selectedNotes.value = <Note>{};
    }

    Future<void> confirmSelection() async {
      isLoading.value = true;
      try {
        unawaited(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardNotesSelected,
          ),
        );
        onNotesSelected(selectedNotes.value.toList());
        Navigator.of(context).pop();
      } finally {
        isLoading.value = false;
      }
    }

    return DorBottomSheet(
      title: strings.select_multiple_notes_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: DorPaginatedPage<SelectMultipleNotesCubit, Note>(
              displayItemsCounter: false,
              separatorHeight: context.spacing.xs,
              listPadding: EdgeInsetsDirectional.only(
                top: context.spacing.sm,
                start: context.spacing.sm,
                end: context.spacing.sm,
                bottom: context.spacing.xxl + context.spacing.s,
              ),
              blocFactory: () => cubit,
              itemBuilder: (BuildContext context, List<Note> notes, int index) {
                if (index >= notes.length) {
                  return const SizedBox.shrink();
                }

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
                  child: _SelectableNoteTile(
                    note: note,
                    checked: selectedNotes.value.where((Note selectedNote) => selectedNote.id == note.id).isNotEmpty,
                    enabled: !isLoading.value,
                    onTap: () => toggleNoteSelection(note),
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
                        strings.select_multiple_notes_bottom_sheet_selected_count_prefix,
                        style: context.typography.bodyMedium.colored(
                          context.colors.neutral.shade30,
                        ),
                      ),
                      Text(
                        strings.select_multiple_notes_bottom_sheet_selected_count_suffix(
                          selectedNotes.value.length,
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
                        text: strings.select_multiple_notes_bottom_sheet_clear_all,
                        enabled: selectedNotes.value.isNotEmpty,
                        onPressed: clearAll,
                      ),
                    ),
                    SizedBox(width: context.spacing.s),
                    Expanded(
                      child: DorButton.elevated(
                        text: strings.select_multiple_notes_bottom_sheet_confirm,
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

class _SelectableNoteTile extends StatelessWidget {
  const _SelectableNoteTile({
    required this.checked,
    required this.enabled,
    required this.note,
    required this.onTap,
  });

  final Note note;
  final VoidCallback onTap;
  final bool enabled;
  final bool checked;

  @override
  Widget build(BuildContext context) => NoteListTile(
    title: note.mood.toString(),
    icon: note.mood.icon,
    secondaryTitle: note.title,
    description: note.description,
    onTap: enabled ? onTap : () {},
    action: DorCheckbox(
      isChecked: checked,
      onChanged: (_) => onTap(),
      isDisabled: !enabled,
    ),
  );
}
