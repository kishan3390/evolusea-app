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

  static String m0(version) => "Versi ${version}";

  static String m1(maxLength) => "Maks. ${maxLength} karakter";

  static String m2(maxLength) => "Maks. ${maxLength} karakter";

  static String m3(name, surname) => "${name} ${surname}";

  static String m4(storeName) =>
      "Tidak dapat membuka halaman langganan toko. Silakan kunjungi ${storeName} untuk mengelola langganan Anda.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_version": m0,
    "belief_system_header_label": MessageLookupByLibrary.simpleMessage(
      "Sistem kepercayaan",
    ),
    "change_compass_personality_page_error":
        MessageLookupByLibrary.simpleMessage(
          "Gagal mengubah kepribadian Compass. Silakan coba lagi.",
        ),
    "change_compass_personality_page_retry":
        MessageLookupByLibrary.simpleMessage("Coba lagi"),
    "change_compass_personality_page_save_button":
        MessageLookupByLibrary.simpleMessage("Simpan perubahan"),
    "change_compass_personality_page_success":
        MessageLookupByLibrary.simpleMessage(
          "Anda mengubah kepribadian Kompas",
        ),
    "change_compass_personality_page_title":
        MessageLookupByLibrary.simpleMessage("Nada Compass"),
    "change_goal_page_error": MessageLookupByLibrary.simpleMessage(
      "Gagal mengubah tujuan. Silakan coba lagi.",
    ),
    "change_goal_page_retry": MessageLookupByLibrary.simpleMessage("Coba lagi"),
    "change_goal_page_save_button": MessageLookupByLibrary.simpleMessage(
      "Simpan perubahan",
    ),
    "change_goal_page_success": MessageLookupByLibrary.simpleMessage(
      "Anda mengubah tujuan Anda",
    ),
    "change_goal_page_title": MessageLookupByLibrary.simpleMessage(
      "Ubah sasaran Anda",
    ),
    "country_header_label": MessageLookupByLibrary.simpleMessage("Negara"),
    "edit_personal_data_page_about_you_helper": m1,
    "edit_personal_data_page_about_you_hint":
        MessageLookupByLibrary.simpleMessage(
          "Ini adalah contoh deskripsi saya",
        ),
    "edit_personal_data_page_about_you_label":
        MessageLookupByLibrary.simpleMessage("Tentang Anda (Opsional)"),
    "edit_personal_data_page_belief_system_label":
        MessageLookupByLibrary.simpleMessage("Sistem kepercayaan"),
    "edit_personal_data_page_country_label":
        MessageLookupByLibrary.simpleMessage("Negara"),
    "edit_personal_data_page_error": MessageLookupByLibrary.simpleMessage(
      "Gagal memperbarui data pribadi. Silakan coba lagi.",
    ),
    "edit_personal_data_page_retry": MessageLookupByLibrary.simpleMessage(
      "Coba lagi",
    ),
    "edit_personal_data_page_save_button": MessageLookupByLibrary.simpleMessage(
      "Simpan perubahan",
    ),
    "edit_personal_data_page_success": MessageLookupByLibrary.simpleMessage(
      "Data pribadi telah diperbarui",
    ),
    "edit_personal_data_page_title": MessageLookupByLibrary.simpleMessage(
      "Edit data pribadi",
    ),
    "edit_personal_data_page_username_helper": m2,
    "edit_personal_data_page_username_label":
        MessageLookupByLibrary.simpleMessage("Nama pengguna"),
    "invalid_username_message": MessageLookupByLibrary.simpleMessage(
      "Maksimal 30 karakter diizinkan: huruf Inggris, angka, karakter Thailand, _ dan -; tidak boleh diawali dengan _ atau -",
    ),
    "logged_out_failure_message": MessageLookupByLibrary.simpleMessage(
      "Anda telah dikeluarkan, tetapi terjadi kesalahan",
    ),
    "logged_out_success_message": MessageLookupByLibrary.simpleMessage(
      "Anda telah berhasil keluar",
    ),
    "personal_details_page_button_save": MessageLookupByLibrary.simpleMessage(
      "Simpan perubahan",
    ),
    "personal_details_page_description": MessageLookupByLibrary.simpleMessage(
      "Deskripsi data pribadi",
    ),
    "personal_details_page_field_birth_date":
        MessageLookupByLibrary.simpleMessage("Tanggal lahir"),
    "personal_details_page_field_name": MessageLookupByLibrary.simpleMessage(
      "Nama",
    ),
    "personal_details_page_field_surname": MessageLookupByLibrary.simpleMessage(
      "Nama Belakang",
    ),
    "personal_details_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "Detail pribadi berhasil disimpan!",
        ),
    "personal_details_page_title": MessageLookupByLibrary.simpleMessage(
      "Data pribadi",
    ),
    "profile_page_app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "profile_page_change_goal": MessageLookupByLibrary.simpleMessage(
      "Ubah tujuan Anda",
    ),
    "profile_page_change_password": MessageLookupByLibrary.simpleMessage(
      "Ubah kata sandi",
    ),
    "profile_page_change_password_success":
        MessageLookupByLibrary.simpleMessage("Kata sandi berhasil diubah"),
    "profile_page_compass_tone": MessageLookupByLibrary.simpleMessage(
      "Ubah nada kompas AI",
    ),
    "profile_page_contact": MessageLookupByLibrary.simpleMessage("Kontak"),
    "profile_page_delete_account": MessageLookupByLibrary.simpleMessage(
      "Hapus akun",
    ),
    "profile_page_formated_username": m3,
    "profile_page_google_play": MessageLookupByLibrary.simpleMessage(
      "Google Play",
    ),
    "profile_page_licenses": MessageLookupByLibrary.simpleMessage("Lisensi"),
    "profile_page_logout": MessageLookupByLibrary.simpleMessage("Keluar"),
    "profile_page_logout_confirmation_cancel":
        MessageLookupByLibrary.simpleMessage("Batal"),
    "profile_page_logout_confirmation_confirm":
        MessageLookupByLibrary.simpleMessage("Keluar"),
    "profile_page_logout_confirmation_message":
        MessageLookupByLibrary.simpleMessage("Apakah Anda yakin ingin keluar?"),
    "profile_page_logout_confirmation_title":
        MessageLookupByLibrary.simpleMessage("Keluar"),
    "profile_page_notifications": MessageLookupByLibrary.simpleMessage(
      "Notifikasi",
    ),
    "profile_page_open_store_error": m4,
    "profile_page_personal_data": MessageLookupByLibrary.simpleMessage(
      "Data pribadi",
    ),
    "profile_page_premium": MessageLookupByLibrary.simpleMessage(
      "Dapatkan panduan premium",
    ),
    "profile_page_premium_button_label": MessageLookupByLibrary.simpleMessage(
      "Dapatkan panduan premium",
    ),
    "profile_page_premium_manage_button_label":
        MessageLookupByLibrary.simpleMessage("Kelola premium"),
    "profile_page_privacy_policy": MessageLookupByLibrary.simpleMessage(
      "Kebijakan privasi",
    ),
    "profile_page_terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "Syarat dan ketentuan",
    ),
    "profile_page_theme_switcher_title": MessageLookupByLibrary.simpleMessage(
      "Mode gelap",
    ),
    "profile_page_title": MessageLookupByLibrary.simpleMessage("Pengaturan"),
  };
}
