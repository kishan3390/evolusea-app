class NotesApiRoutes {
  static const String notes = '/users/me/notes';
  static const String note = '/users/me/notes/{noteId}';
  // TODO(BH-197): Change endpoint when backend will create a dedicated one
  static const String getHomeNotes = '/users/me/notes?page=1&perPage=10';

  static const String getNoteQuota = '/users/me/notes/quota';
}
