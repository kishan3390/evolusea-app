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

  static String m0(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'item', other: 'items')}";

  static String m1(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'Papan', other: 'Papan')} dibuat";

  static String m2(maxLength) =>
      "${Intl.plural(maxLength, one: 'Maks. ${maxLength} karakter', other: 'Maks. ${maxLength} karakter')}";

  static String m3(maxLength) =>
      "${Intl.plural(maxLength, one: 'Maks. ${maxLength} karakter', other: 'Maks. ${maxLength} karakter')}";

  static String m4(count) =>
      "${count} ${Intl.plural(count, one: 'catatan', other: 'catatan')}";

  static String m5(count) =>
      "${count} ${Intl.plural(count, one: 'jalur', other: 'jalur')}";

  static String m6(count) =>
      "${count} ${Intl.plural(count, one: 'cerita', other: 'cerita')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "boards_details_page_notes_section_title":
        MessageLookupByLibrary.simpleMessage("Catatan yang disertakan"),
    "boards_details_page_paths_section_title":
        MessageLookupByLibrary.simpleMessage("Jalur Anda dalam papan ini"),
    "boards_details_page_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage(
          "Kisah Kebijaksanaan Anda yang tersimpan",
        ),
    "boards_page_create_new_board_button_label":
        MessageLookupByLibrary.simpleMessage("Buat papan baru"),
    "boards_page_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "Buat papan visi baru dan bangun kisah unik Anda seiring berjalannya waktu.",
    ),
    "boards_page_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "Belum ada papan",
    ),
    "boards_page_list_item_items_count": m0,
    "boards_page_subtitle": m1,
    "boards_page_title": MessageLookupByLibrary.simpleMessage("Papan Visi"),
    "new_vision_board_form_description_field_helper": m2,
    "new_vision_board_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage("Jelaskan papan Anda"),
    "new_vision_board_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("Deskripsi (opsional)"),
    "new_vision_board_form_notes_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit catatan"),
    "new_vision_board_form_notes_section_button_label":
        MessageLookupByLibrary.simpleMessage("Pilih catatan"),
    "new_vision_board_form_notes_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Tempatkan apa yang ada di pikiranmu belakangan ini ke papanmu untuk memberikan lebih banyak makna pada ruangmu.",
        ),
    "new_vision_board_form_notes_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Sertakan lebih banyak catatan"),
    "new_vision_board_form_notes_section_title":
        MessageLookupByLibrary.simpleMessage("Catatan"),
    "new_vision_board_form_paths_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit jalur"),
    "new_vision_board_form_paths_section_button_label":
        MessageLookupByLibrary.simpleMessage("Pilih jalur"),
    "new_vision_board_form_paths_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Pilih Jalur yang selaras dengan Anda dan biarkan itu menjadi bagian dari perjalanan papan Anda.",
        ),
    "new_vision_board_form_paths_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Sertakan lebih banyak jalur"),
    "new_vision_board_form_paths_section_title":
        MessageLookupByLibrary.simpleMessage("Jalur"),
    "new_vision_board_form_submit_button_label":
        MessageLookupByLibrary.simpleMessage("Simpan papan baru"),
    "new_vision_board_form_title_field_helper": m3,
    "new_vision_board_form_title_field_hint":
        MessageLookupByLibrary.simpleMessage("Masukkan judul papan Anda"),
    "new_vision_board_form_title_field_label":
        MessageLookupByLibrary.simpleMessage("Judul"),
    "new_vision_board_form_wisdom_stories_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("Edit cerita"),
    "new_vision_board_form_wisdom_stories_section_button_label":
        MessageLookupByLibrary.simpleMessage("Pilih cerita"),
    "new_vision_board_form_wisdom_stories_section_description":
        MessageLookupByLibrary.simpleMessage(
          "Taruh apa yang ada di pikiran Anda belakangan ini di papan Anda untuk memberikan lebih banyak makna pada ruang Anda.",
        ),
    "new_vision_board_form_wisdom_stories_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("Sertakan lebih banyak cerita"),
    "new_vision_board_form_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage("Kisah-kisah kebijaksanaan"),
    "new_vision_board_page_about_section_title":
        MessageLookupByLibrary.simpleMessage("Tentang"),
    "new_vision_board_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Tetap tambah"),
    "new_vision_board_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("Ya, buang"),
    "new_vision_board_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Jika Anda melakukannya sekarang, masukan Anda akan hilang. Anda dapat terus mengedit sebagai gantinya.",
        ),
    "new_vision_board_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("Buang papan ini?"),
    "new_vision_board_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi masalah saat menambahkan papan Anda",
        ),
    "new_vision_board_page_title": MessageLookupByLibrary.simpleMessage(
      "Papan baru",
    ),
    "new_vision_board_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("Tutup"),
    "select_multiple_notes_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Bersihkan semua"),
    "select_multiple_notes_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Konfirmasi"),
    "select_multiple_notes_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("Anda saat ini telah memilih:"),
    "select_multiple_notes_bottom_sheet_selected_count_suffix": m4,
    "select_multiple_notes_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Pilih catatan"),
    "select_multiple_paths_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Hapus semua"),
    "select_multiple_paths_bottom_sheet_close":
        MessageLookupByLibrary.simpleMessage("Tutup"),
    "select_multiple_paths_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Konfirmasi"),
    "select_multiple_paths_bottom_sheet_future_paths":
        MessageLookupByLibrary.simpleMessage("Jalur masa depan"),
    "select_multiple_paths_bottom_sheet_past_paths":
        MessageLookupByLibrary.simpleMessage("Jalur sebelumnya"),
    "select_multiple_paths_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("Anda saat ini telah memilih:"),
    "select_multiple_paths_bottom_sheet_selected_count_suffix": m5,
    "select_multiple_paths_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Pilih jalur"),
    "select_multiple_paths_bottom_sheet_today_paths":
        MessageLookupByLibrary.simpleMessage("Jalur hari ini"),
    "select_multiple_wisdom_stories_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("Hapus semua"),
    "select_multiple_wisdom_stories_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("Konfirmasi"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("Anda saat ini telah memilih:"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix": m6,
    "select_multiple_wisdom_stories_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("Pilih kisah-kisah hikmah"),
    "vision_board_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Papan berhasil ditambahkan",
    ),
    "vision_board_delete_error_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Ada masalah saat menghapus papan Anda",
        ),
    "vision_board_details_page_edit_button_label":
        MessageLookupByLibrary.simpleMessage("Edit papan"),
    "vision_board_notes_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Catatan berhasil diubah"),
    "vision_board_paths_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Jalur berhasil dimodifikasi"),
    "vision_board_wisdom_stories_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "Kisah Kebijaksanaan berhasil dimodifikasi",
        ),
  };
}
