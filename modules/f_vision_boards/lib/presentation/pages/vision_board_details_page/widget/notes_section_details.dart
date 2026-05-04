import 'package:core/utils/navigation_callback.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/widgets/vision_board_item_section.dart';
import 'package:flutter/material.dart';
import 'package:collection/collection.dart';

class NotesSectionDetails extends StatelessWidget {
  const NotesSectionDetails({
    required this.notes,
    required this.onNoteTap,
  });

  final List<Note> notes;
  final NavigationCallbackWithParams<String> onNoteTap;

  @override
  @override
  Widget build(BuildContext context) => VisionBoardItemSection(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
    title: FVisionBoardsStrings.of(context).boards_details_page_notes_section_title,
    hideButton: true,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: notes
                .mapIndexed(
                  (int index, Note note) => Padding(
                    padding: EdgeInsets.only(
                      right: index < notes.length - 1 ? context.spacing.xs : 0,
                    ),
                    child: _NoteListItem(
                      note: note,
                      onTap: () => onNoteTap(context, note.id),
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

class _NoteListItem extends StatelessWidget {
  const _NoteListItem({
    required this.note,
    required this.onTap,
  });

  final Note note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: MediaQuery.of(context).size.width - context.spacing.sm * 2,
    child: NoteListTile(
      onTap: onTap,
      icon: note.mood.icon,
      title: note.mood.toString(),
      secondaryTitle: note.title,
      description: note.description,
    ),
  );
}
