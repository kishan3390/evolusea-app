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
    "edit_path_page_title": MessageLookupByLibrary.simpleMessage("Edit jalur"),
    "new_path_form_date_field_hint": MessageLookupByLibrary.simpleMessage(
      "Pilih tanggal jalur Anda",
    ),
    "new_path_form_date_field_label": MessageLookupByLibrary.simpleMessage(
      "Tanggal",
    ),
    "new_path_form_description_field_helper": m0,
    "new_path_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "Masukkan beberapa info tentang jalur baru Anda",
        ),
    "new_path_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Deskripsi (opsional)"),
    "new_path_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Simpan jalur baru",
    ),
    "new_path_form_title_field_helper": m1,
    "new_path_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "Masukkan judul jalur Anda",
    ),
    "new_path_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "Judul",
    ),
    "new_path_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Terus tambah"),
    "new_path_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, buang"),
    "new_path_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Jika Anda melakukannya sekarang, masukan Anda akan hilang. Anda dapat melanjutkan pengeditan sebagai gantinya.",
        ),
    "new_path_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Buang jalur ini?"),
    "new_path_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Tetap edit"),
    "new_path_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, buang"),
    "new_path_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Jika Anda melakukannya, editan Anda akan hilang. Anda dapat terus mengedit sebagai gantinya.",
        ),
    "new_path_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("Keluar tanpa menyimpan?"),
    "new_path_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "Perbarui tindakan",
    ),
    "new_path_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi masalah saat menambahkan jalur Anda",
        ),
    "new_path_page_title": MessageLookupByLibrary.simpleMessage("Tambah jalur"),
    "new_path_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Tutup"),
    "path_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Jalur berhasil ditambahkan",
    ),
    "path_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Jalur berhasil dihapus",
    ),
    "path_details_page_complete_path_button_label":
        MessageLookupByLibrary.simpleMessage("Lengkap"),
    "path_details_page_delete_path_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Hapus"),
    "path_details_page_delete_path_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Batal"),
    "path_details_page_delete_path_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Konfirmasi"),
    "path_details_page_delete_path_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Setelah dihapus, ini tidak akan muncul di jurnal Anda dan Anda tidak dapat membatalkan ini.",
        ),
    "path_details_page_delete_path_dialog_title":
        MessageLookupByLibrary.simpleMessage("Hapus jalur ini?"),
    "path_details_page_edit_path_button_label":
        MessageLookupByLibrary.simpleMessage("Sunting"),
    "path_details_page_restore_path_button_label":
        MessageLookupByLibrary.simpleMessage("Pulihkan"),
    "path_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Terjadi masalah dengan jalur Anda",
    ),
    "path_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Jalur berhasil diperbarui",
    ),
    "paths_tab_add_path_button_label": MessageLookupByLibrary.simpleMessage(
      "Tambahkan jalur baru",
    ),
    "paths_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Pilih fokus Anda dan tambahkan Path untuk melanjutkannya nanti",
    ),
    "paths_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "Belum ada tindakan",
    ),
    "paths_tab_status_update_failure_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi masalah saat memperbarui jalur Anda",
        ),
    "paths_tab_status_update_restore_success_message":
        MessageLookupByLibrary.simpleMessage(
          "Anda telah memulihkan tindakan Anda",
        ),
    "paths_tab_status_update_success_message":
        MessageLookupByLibrary.simpleMessage(
          "Anda telah menyelesaikan tindakan Anda",
        ),
    "paths_tab_title": MessageLookupByLibrary.simpleMessage(
      "Jalur terbaru Anda",
    ),
  };
}
