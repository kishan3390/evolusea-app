import 'package:collection/collection.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/generated/assets.gen.dart' as design_system_assets;
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeNotesSection extends StatelessWidget {
  const HomeNotesSection({
    required List<Note> notes,
    required void Function(String) onNotePressed,
    required VoidCallback onAddNote,
    super.key,
  }) : _notes = notes,
       _onNotePressed = onNotePressed,
       _onAddNote = onAddNote;

  final List<Note> _notes;
  final void Function(String) _onNotePressed;
  final VoidCallback _onAddNote;

  @override
  Widget build(BuildContext context) => _notes.isNotEmpty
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
                FHomeStrings.of(context).home_notes_widget_header,
                style: context.typography.titleSmall.colored(context.colors.neutral.shade0),
              ),
            ),
            _notes.length == 1
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.spacing.s),
                    child: NoteListTile(
                      onTap: () => _onNotePressed(_notes.first.id),
                      icon: _notes.first.mood.icon,
                      title: _notes.first.mood.toString(),
                      secondaryTitle: _notes.first.title,
                      description: _notes.first.description,
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _notes
                            .mapIndexed(
                              (int index, Note note) => Padding(
                                padding: EdgeInsets.only(right: index < _notes.length - 1 ? context.spacing.xs : 0),
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width - context.spacing.sm * 2,
                                  child: NoteListTile(
                                    onTap: () => _onNotePressed(note.id),
                                    icon: note.mood.icon,
                                    title: note.mood.toString(),
                                    secondaryTitle: note.title,
                                    description: note.description,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
          ],
        )
      : _NotesEmptyCTA(onAddNote: _onAddNote);
}

class _NotesEmptyCTA extends StatelessWidget {
  const _NotesEmptyCTA({
    required VoidCallback onAddNote,
  }) : _onAddNote = onAddNote;

  final VoidCallback _onAddNote;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.sm),
    child: InkWell(
      onTap: _onAddNote,
      borderRadius: BorderRadius.circular(context.designSystem.radiusL),
      child: Ink(
        decoration: BoxDecoration(
          color: context.colors.neutral.shade80,
          borderRadius: BorderRadius.circular(context.designSystem.radiusL),
        ),
        padding: EdgeInsets.all(context.spacing.sm),
        child: Column(
          children: <Widget>[
            Ink(
              decoration: BoxDecoration(
                color: context.colors.neutral.shade70,
                borderRadius: BorderRadius.circular(context.designSystem.radiusM),
              ),
              padding: EdgeInsets.all(context.spacing.s),
              child: SvgPicture.asset(
                design_system_assets.Assets.images.svg.icons.edit,
                width: context.spacing.m,
                height: context.spacing.m,
                colorFilter: ColorFilter.mode(
                  context.colors.neutral.shade30,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: context.spacing.sm),
            Text(
              FHomeStrings.of(context).home_notes_widget_empty_header,
              style: context.typography.titleSmall.colored(context.colors.neutral.shade0),
            ),
            SizedBox(height: context.spacing.xs),
            Text(
              FHomeStrings.of(context).home_notes_widget_empty_body,
              style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
