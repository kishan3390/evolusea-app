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
      "${itemsCount} ${Intl.plural(itemsCount, one: 'hasil', other: 'hasil')} ditampilkan";

  static String m1(currentStep, totalSteps) =>
      "Langkah ${currentStep}/${totalSteps}";

  static String m2(url) =>
      "Tidak dapat membuka browser eksternal untuk URL yang ditentukan: ${url}\nAlamat situs web disalin ke papan klip. Harap buka secara manual.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Masuk dengan Apple"),
    "belief_system_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "Konfirmasi",
    ),
    "belief_system_modal_title": MessageLookupByLibrary.simpleMessage(
      "Pilih sistem kepercayaan",
    ),
    "belief_system_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "Sistem kepercayaan dipilih",
    ),
    "country_code_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "Konfirmasi",
    ),
    "country_code_modal_no_results_subtitle":
        MessageLookupByLibrary.simpleMessage(
          "Periksa nama negara yang diketik atau coba cari yang lain",
        ),
    "country_code_modal_no_results_title": MessageLookupByLibrary.simpleMessage(
      "Tidak ada hasil yang ditemukan",
    ),
    "country_code_modal_search_hint": MessageLookupByLibrary.simpleMessage(
      "Cari negaramu",
    ),
    "country_code_modal_title": MessageLookupByLibrary.simpleMessage(
      "Pilih negara",
    ),
    "country_code_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "Negara terpilih",
    ),
    "date_picker_button_label": MessageLookupByLibrary.simpleMessage(
      "Konfirmasi tanggal",
    ),
    "date_picker_title": MessageLookupByLibrary.simpleMessage("Pilih tanggal"),
    "dor_error_box_message": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan.",
    ),
    "dor_error_box_retry_button_label": MessageLookupByLibrary.simpleMessage(
      "Coba lagi",
    ),
    "dor_loading_box_accessibility_label": MessageLookupByLibrary.simpleMessage(
      "Animasi memuat",
    ),
    "dor_paginated_page_items_counter": m0,
    "dor_step_indicator_subpage_back": MessageLookupByLibrary.simpleMessage(
      "Kembali",
    ),
    "dor_step_indicator_subpage_complete": MessageLookupByLibrary.simpleMessage(
      "Selesai",
    ),
    "dor_step_indicator_subpage_continue": MessageLookupByLibrary.simpleMessage(
      "Lanjutkan",
    ),
    "dor_step_indicator_subpage_finish": MessageLookupByLibrary.simpleMessage(
      "Selesai",
    ),
    "dor_step_indicator_subpage_next": MessageLookupByLibrary.simpleMessage(
      "Berikutnya",
    ),
    "dor_step_indicator_subpage_step_count": m1,
    "dor_top_app_bar_close_icon_label": MessageLookupByLibrary.simpleMessage(
      "Tutup",
    ),
    "dor_top_app_bar_navigate_before_label":
        MessageLookupByLibrary.simpleMessage("Kembali"),
    "generic_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan.",
    ),
    "generic_language_name_english": MessageLookupByLibrary.simpleMessage(
      "Bahasa Inggris",
    ),
    "generic_language_name_indonesian": MessageLookupByLibrary.simpleMessage(
      "Indonesia",
    ),
    "generic_language_name_thai": MessageLookupByLibrary.simpleMessage("Thai"),
    "go_premium_banner_title": MessageLookupByLibrary.simpleMessage(
      "Anda telah mencapai batas harian dari paket gratis Anda.",
    ),
    "go_premium_banner_title_bold": MessageLookupByLibrary.simpleMessage(
      "Beralih ke Premium",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Masuk dengan Google"),
    "mood_bottom_sheet_button_label": MessageLookupByLibrary.simpleMessage(
      "Konfirmasi suasana hati",
    ),
    "mood_bottom_sheet_title": MessageLookupByLibrary.simpleMessage(
      "Pilih suasana hati",
    ),
    "note_list_tile_title": MessageLookupByLibrary.simpleMessage(
      "Suasana hati yang dipilih:",
    ),
    "password_validation_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu huruf kecil."),
    "password_validation_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu angka."),
    "password_validation_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage(
          "Setidaknya satu karakter khusus.",
        ),
    "password_validation_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu huruf kapital."),
    "password_validation_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("Minimal 8 karakter."),
    "path_action_complete_label": MessageLookupByLibrary.simpleMessage(
      "Selesai",
    ),
    "path_action_restore_label": MessageLookupByLibrary.simpleMessage(
      "Pulihkan",
    ),
    "path_details_page_awaiting_path_status_label":
        MessageLookupByLibrary.simpleMessage("Menunggu"),
    "path_details_page_completed_path_status_label":
        MessageLookupByLibrary.simpleMessage("Selesai"),
    "path_details_page_overdue_path_status_label":
        MessageLookupByLibrary.simpleMessage("Terlambat"),
    "path_item_tap_hint": MessageLookupByLibrary.simpleMessage(
      "Tampilkan detail jalur",
    ),
    "time_to_read_10_minutes": MessageLookupByLibrary.simpleMessage("10 menit"),
    "time_to_read_20_minutes": MessageLookupByLibrary.simpleMessage("20 menit"),
    "time_to_read_5_minutes": MessageLookupByLibrary.simpleMessage("5 menit"),
    "time_to_read_over_20_minutes": MessageLookupByLibrary.simpleMessage(
      "Lebih dari 20 menit",
    ),
    "webview_page_error_message": MessageLookupByLibrary.simpleMessage(
      "Ada yang salah.",
    ),
    "webview_page_failed_to_load_website_message": m2,
    "webview_page_no_internet_connection_message":
        MessageLookupByLibrary.simpleMessage("Tidak ada koneksi internet"),
    "webview_page_webview_unavailable_message":
        MessageLookupByLibrary.simpleMessage(
          "Konten tidak dapat ditampilkan dalam aplikasi. Mengalihkan ke browser eksternal.",
        ),
  };
}
