import 'package:core/routing/utils/route_definition.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/add_new_note_page.dart';
import 'package:f_notes/presentation/pages/note_details_page/note_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class FNotesRoutes {
  static const RouteDefinition addNewNote = RouteDefinition(
    path: '/add-new-note',
    name: 'f_notes_add_new_note',
  );

  static const RouteDefinition noteDetails = RouteDefinition(
    path: '/note-details/:noteId',
    name: 'f_notes_note_details',
  );

  static const RouteDefinition paywall = RouteDefinition(
    path: '/paywall',
    name: 'f_notes_paywall',
  );

  static List<GoRoute> getSubtree() => <GoRoute>[
    GoRoute(
      path: addNewNote.path,
      name: addNewNote.name,
      builder: (BuildContext context, GoRouterState state) => AddNewNotePage(
        note: state.extra as Note?,
        popToRouteName: state.uri.queryParameters['popToRouteName'],
      ),
    ),
    GoRoute(
      path: noteDetails.path,
      name: noteDetails.name,
      builder: (BuildContext context, GoRouterState state) => NoteDetailsPage(
        noteId: state.pathParameters['noteId']!,
        popToRouteNameAfterEdit: state.uri.queryParameters['popToRouteNameAfterEdit'],
      ),
    ),
  ];
}
