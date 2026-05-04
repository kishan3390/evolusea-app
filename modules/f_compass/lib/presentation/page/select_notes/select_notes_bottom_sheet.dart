import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/components/day_label_wrapper.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/page/select_notes/cubit/select_notes_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:provider/provider.dart';

class SelectNotesBottomSheet extends HookWidget {
  const SelectNotesBottomSheet({required this.onNoteSelected, super.key});

  final AsyncValueSetter<Note> onNoteSelected;

  @override
  Widget build(BuildContext context) {
    final SelectNotesCubit cubit = useBloc<SelectNotesCubit>();

    final ValueNotifier<Note?> selectedNote = useState<Note?>(null);
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final LanguageProvider languageProvider = context.read<LanguageProvider>();

    final FCompassStrings strings = FCompassStrings.of(context);

    return DorBottomSheet(
      title: strings.select_notes_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: RadioGroup<Note>(
              groupValue: selectedNote.value,
              onChanged: (Note? value) {
                if (value != null) {
                  selectedNote.value = value;
                }
              },
              child: DorPaginatedPage<SelectNotesCubit, Note>(
                displayItemsCounter: true,
                separatorHeight: context.spacing.xs,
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
                    child: _SelectableNoteTile(
                      note: note,
                      onTap: () => selectedNote.value = note,
                    ),
                  );
                },
                // This should never be shown - notes are expected to be present at this stage
                emptyBuilder: (BuildContext context) => const SizedBox.shrink(),
                fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
                listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
              ),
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
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm, vertical: context.spacing.s),
            child: DorButton.elevated(
              text: strings.select_notes_bottom_sheet_button,
              enabled: selectedNote.value != null,
              isLoading: isLoading.value,
              onPressed: () async {
                isLoading.value = true;
                await onNoteSelected(selectedNote.value!);
                isLoading.value = false;
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectableNoteTile extends StatelessWidget {
  const _SelectableNoteTile({
    required this.note,
    required this.onTap,
  });

  final Note note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => NoteListTile(
    title: note.mood.toString(),
    icon: note.mood.icon,
    onTap: onTap,
    secondaryTitle: note.title,
    description: note.description,
    action: DorRadio<Note>(value: note),
  );
}
