// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a id locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'id';

  static String m0(maxLength) =>
      "${Intl.plural(maxLength, one: 'Maks. ${maxLength} karakter', other: 'Maks. ${maxLength} karakter')}";

  static String m1(maxLength) =>
      "${Intl.plural(maxLength, one: 'Maks. ${maxLength} karakter', other: 'Maks. ${maxLength} karakter')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "new_note_form_description_field_helper": m0,
    "new_note_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "Masukkan beberapa info tentang catatan baru Anda",
        ),
    "new_note_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Deskripsi (opsional)"),
    "new_note_form_mood_field_hint": MessageLookupByLibrary.simpleMessage(
      "Pilih suasana hati Anda hari ini",
    ),
    "new_note_form_mood_field_label": MessageLookupByLibrary.simpleMessage(
      "Suasana hati",
    ),
    "new_note_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Simpan catatan baru",
    ),
    "new_note_form_title_field_helper": m1,
    "new_note_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "Masukkan judul catatan Anda",
    ),
    "new_note_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "Judul",
    ),
    "new_note_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Tetap tambah"),
    "new_note_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, buang"),
    "new_note_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Jika Anda melakukannya sekarang, masukan Anda akan hilang. Anda dapat terus mengedit sebagai gantinya.",
        ),
    "new_note_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Buang catatan ini?"),
    "new_note_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Tetap sunting"),
    "new_note_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, keluar"),
    "new_note_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Jika Anda melakukannya, editan Anda akan hilang. Anda dapat memilih untuk tetap mengedit.",
        ),
    "new_note_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("Keluar tanpa menyimpan?"),
    "new_note_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "Perbarui catatan",
    ),
    "new_note_page_edit_title": MessageLookupByLibrary.simpleMessage(
      "Edit catatan",
    ),
    "new_note_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Ada masalah saat menambahkan catatan Anda",
        ),
    "new_note_page_title": MessageLookupByLibrary.simpleMessage(
      "Tambahkan catatan",
    ),
    "new_note_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Tutup"),
    "note_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Catatan berhasil ditambahkan",
    ),
    "note_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Catatan berhasil dihapus",
    ),
    "note_details_page_delete_note_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Hapus catatan"),
    "note_details_page_delete_note_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Batal"),
    "note_details_page_delete_note_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, hapus"),
    "note_details_page_delete_note_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Setelah dihapus, itu tidak akan muncul di jurnal Anda dan Anda tidak dapat membatalkan ini.",
        ),
    "note_details_page_delete_note_dialog_title":
        MessageLookupByLibrary.simpleMessage("Hapus catatan ini?"),
    "note_details_page_edit_note_button_label":
        MessageLookupByLibrary.simpleMessage("Edit catatan"),
    "note_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Catatan berhasil diperbarui",
    ),
    "notes_tab_add_new_note_button_label": MessageLookupByLibrary.simpleMessage(
      "Tambahkan catatan baru",
    ),
    "notes_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Bagikan hal-hal yang penting bagi Anda saat ini. Kami akan menyimpannya dalam jurnal Anda dan mengunjunginya bersama kapan saja.",
    ),
    "notes_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "Belum ada catatan",
    ),
    "notes_tab_title": MessageLookupByLibrary.simpleMessage(
      "Catatan terbaru Anda",
    ),
  };
}
