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

  static String m0(termsAndConditionsUrl, privacyPolicyUrl) =>
      "Dengan melanjutkan, Anda menyetujui <a href=\'${termsAndConditionsUrl}\'>Syarat & Ketentuan</a> kami dan mengakui Anda telah membaca <a href=\'${privacyPolicyUrl}\'>Kebijakan Privasi</a> kami.";

  static String m1(index) => "Langkah 2 - item ${index}";

  static String m2(privacyPolicyUrl, termsAndConditionsUrl) =>
      "Saya menerima <a href=\'${privacyPolicyUrl}\'>Kebijakan Privasi</a> dan <a href=\'${termsAndConditionsUrl}\'>Syarat & Ketentuan</a> Evolusea.";

  static String m3(count) =>
      "${Intl.plural(count, one: 'Anda dapat mengirim email lagi dalam ${count} detik', other: 'Anda dapat mengirim email lagi dalam ${count} detik')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Masuk dengan Apple"),
    "change_password_page_button_save": MessageLookupByLibrary.simpleMessage(
      "Simpan kata sandi baru",
    ),
    "change_password_page_current_password_field_hint":
        MessageLookupByLibrary.simpleMessage("Kata sandi saat ini"),
    "change_password_page_current_password_field_label":
        MessageLookupByLibrary.simpleMessage("Kata sandi saat ini"),
    "change_password_page_description": MessageLookupByLibrary.simpleMessage(
      "Mohon atur kata sandi baru Anda. Kata sandi baru akan digunakan saat masuk.",
    ),
    "change_password_page_new_password_field_hint":
        MessageLookupByLibrary.simpleMessage("Kata sandi baru"),
    "change_password_page_new_password_field_label":
        MessageLookupByLibrary.simpleMessage("Kata sandi baru"),
    "change_password_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Kata sandi Anda telah diubah"),
    "change_password_page_title": MessageLookupByLibrary.simpleMessage(
      "Ubah kata sandi",
    ),
    "delete_account_email_page_description": MessageLookupByLibrary.simpleMessage(
      "Anda yakin ingin menghapus akun Anda? Setelah dihapus, Anda tidak akan dapat membatalkan ini, dan Anda akan kehilangan akses ke aplikasi bersama dengan semua data dan preferensi yang tersimpan\n\nJika Anda ingin melanjutkan, masukkan kata sandi Anda di kolom di bawah:",
    ),
    "delete_account_page_button": MessageLookupByLibrary.simpleMessage(
      "Hapus akun",
    ),
    "delete_account_page_confirm_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("Batal"),
    "delete_account_page_confirm_dialog_action_delete":
        MessageLookupByLibrary.simpleMessage("Hapus"),
    "delete_account_page_confirm_dialog_description":
        MessageLookupByLibrary.simpleMessage(
          "Apakah Anda yakin ingin menghapus akun Anda?",
        ),
    "delete_account_page_confirm_dialog_title":
        MessageLookupByLibrary.simpleMessage("Hapus akun"),
    "delete_account_page_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi kesalahan. Coba lagi sebentar.",
        ),
    "delete_account_page_input_password_name":
        MessageLookupByLibrary.simpleMessage("Kata sandi"),
    "delete_account_page_password_input_validation_password_invalid":
        MessageLookupByLibrary.simpleMessage("Kata sandi salah."),
    "delete_account_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("Akun Anda telah dihapus"),
    "delete_account_page_title": MessageLookupByLibrary.simpleMessage(
      "Hapus akun",
    ),
    "delete_account_page_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Tidak dapat memproses permintaan Anda saat ini. Coba lagi sebentar.",
        ),
    "delete_account_page_user_mismatch_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Kredensial yang diberikan tidak cocok dengan pengguna yang sedang login. Coba lagi dengan kredensial yang tepat.",
        ),
    "delete_account_provider_page_description":
        MessageLookupByLibrary.simpleMessage(
          "Penghapusan akun mungkin memerlukan otentikasi ulang. Jika Anda ingin melanjutkan dengan proses penghapusan akun, silakan klik tombol di bawah.",
        ),
    "email_taken_error_message": MessageLookupByLibrary.simpleMessage(
      "Email sudah digunakan.",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("Masuk dengan Google"),
    "incorrect_password_message": MessageLookupByLibrary.simpleMessage(
      "Kata sandi tidak memenuhi persyaratan",
    ),
    "landing_page_accept_legal_disclaimer": m0,
    "landing_page_description": MessageLookupByLibrary.simpleMessage(
      "Tarik napas dan bersantailah dalam perawatan diri dan pertumbuhan diri, sadari momen yang Anda alami. Siapkah untuk langkah kecil?",
    ),
    "landing_page_header": MessageLookupByLibrary.simpleMessage(
      "Ruang yang tenang untuk memulai",
    ),
    "landing_page_login_button_label": MessageLookupByLibrary.simpleMessage(
      "Masuk",
    ),
    "landing_page_or_label": MessageLookupByLibrary.simpleMessage("atau"),
    "landing_page_register_button_label": MessageLookupByLibrary.simpleMessage(
      "Daftar",
    ),
    "language_selection_page_continue_button_label":
        MessageLookupByLibrary.simpleMessage("Lanjut"),
    "language_selection_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "Kami akan menggunakannya di seluruh aplikasi. Anda dapat mengubahnya kapan saja",
    ),
    "language_selection_page_title": MessageLookupByLibrary.simpleMessage(
      "Mari mulai dalam bahasa Anda",
    ),
    "login_page_email_field_hint": MessageLookupByLibrary.simpleMessage(
      "Masukkan alamat email Anda",
    ),
    "login_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "Email",
    ),
    "login_page_password_field_hint": MessageLookupByLibrary.simpleMessage(
      "Masukkan kata sandi Anda",
    ),
    "login_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "Kata Sandi",
    ),
    "login_page_reset_password_description":
        MessageLookupByLibrary.simpleMessage("Lupa kata sandi Anda?"),
    "login_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Masuk",
    ),
    "login_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "Satu langkah kecil untuk memulai",
    ),
    "login_page_title": MessageLookupByLibrary.simpleMessage("Masuk"),
    "password_empty_validation_message": MessageLookupByLibrary.simpleMessage(
      "Kolom kata sandi tidak boleh kosong",
    ),
    "password_too_short_validation_message":
        MessageLookupByLibrary.simpleMessage(
          "Kata sandi harus memiliki setidaknya 8 karakter",
        ),
    "personal_data_onboarding_page_field_name":
        MessageLookupByLibrary.simpleMessage("Nama"),
    "personal_data_onboarding_page_field_surname":
        MessageLookupByLibrary.simpleMessage("Nama Belakang"),
    "personal_data_onboarding_page_step_2": m1,
    "personal_data_onboarding_page_step_3":
        MessageLookupByLibrary.simpleMessage("Langkah 3"),
    "personal_data_onboarding_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "Detail pribadi berhasil disimpan!",
        ),
    "reauthenticate_popup_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi kesalahan. Coba lagi sebentar.",
        ),
    "reauthenticate_popup_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Saat ini tidak dapat memproses permintaan Anda. Coba lagi sebentar.",
        ),
    "reauthenticate_popup_wrong_password_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Email atau sandi salah. Silakan coba lagi.",
        ),
    "register_page_accept_legal_disclaimer": m2,
    "register_page_accept_legal_disclaimer_conjunction":
        MessageLookupByLibrary.simpleMessage("dan"),
    "register_page_accept_legal_disclaimer_end":
        MessageLookupByLibrary.simpleMessage("."),
    "register_page_accept_legal_disclaimer_error_message":
        MessageLookupByLibrary.simpleMessage("Mohon terima untuk melanjutkan."),
    "register_page_accept_legal_disclaimer_privacy_policy":
        MessageLookupByLibrary.simpleMessage("Kebijakan Privasi"),
    "register_page_accept_legal_disclaimer_start":
        MessageLookupByLibrary.simpleMessage("Saya menerima Evolusea’s"),
    "register_page_accept_legal_disclaimer_terms_and_conditions":
        MessageLookupByLibrary.simpleMessage("Syarat & Ketentuan"),
    "register_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "Email",
    ),
    "register_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "Kata Sandi",
    ),
    "register_page_password_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu huruf kecil."),
    "register_page_password_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu angka."),
    "register_page_password_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage(
          "Setidaknya satu karakter spesial.",
        ),
    "register_page_password_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage("Setidaknya satu huruf kapital."),
    "register_page_password_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("Minimal 8 karakter."),
    "register_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "Buat akun",
    ),
    "register_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "Beberapa detail dan Anda sudah masuk. Kami akan memandu Anda.",
    ),
    "register_page_title": MessageLookupByLibrary.simpleMessage("Buat akun"),
    "reset_password_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Terjadi kesalahan. Coba lagi sebentar lagi.",
        ),
    "reset_password_page_description": MessageLookupByLibrary.simpleMessage(
      "Masukkan email yang terkait dengan akun Anda dan kami akan mengirimkan pesan berisi instruksi untuk mengatur ulang kata sandi Anda.",
    ),
    "reset_password_page_email_field_hint":
        MessageLookupByLibrary.simpleMessage("Masukkan alamat email Anda"),
    "reset_password_page_email_field_label":
        MessageLookupByLibrary.simpleMessage("Email"),
    "reset_password_page_error_snack_bar_message":
        MessageLookupByLibrary.simpleMessage(
          "Tunggu sebentar sebelum mengirim email lagi.",
        ),
    "reset_password_page_header": MessageLookupByLibrary.simpleMessage(
      "Setel ulang kata sandi",
    ),
    "reset_password_page_submit_button_label":
        MessageLookupByLibrary.simpleMessage("Setel ulang kata sandi"),
    "reset_password_page_success_snack_bar_message":
        MessageLookupByLibrary.simpleMessage(
          "Tautan setel ulang kata sandi telah dikirim. Periksa email Anda.",
        ),
    "reset_password_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "Tidak dapat memproses permintaan Anda saat ini. Coba lagi sebentar lagi.",
        ),
    "verify_email_dialog_button_ok": MessageLookupByLibrary.simpleMessage(
      "Oke",
    ),
    "verify_email_page_button_send_again_with_delay": m3,
    "verify_email_page_check_spam_label": MessageLookupByLibrary.simpleMessage(
      "Harap periksa spam Anda atau",
    ),
    "verify_email_page_email_failed": MessageLookupByLibrary.simpleMessage(
      "Email tidak terkirim. Silakan coba lagi",
    ),
    "verify_email_page_email_not_received_label":
        MessageLookupByLibrary.simpleMessage("Tidak menerima email?"),
    "verify_email_page_email_sent": MessageLookupByLibrary.simpleMessage(
      "Email berhasil dikirim",
    ),
    "verify_email_page_email_verification_header":
        MessageLookupByLibrary.simpleMessage("Konfirmasi alamat email Anda"),
    "verify_email_page_email_verification_message_end":
        MessageLookupByLibrary.simpleMessage(
          ". Silakan ikuti tautan untuk melanjutkan pembuatan profil Anda.",
        ),
    "verify_email_page_email_verification_message_start":
        MessageLookupByLibrary.simpleMessage(
          "Kami telah mengirimkan konfirmasi pendaftaran ke email Anda:",
        ),
    "verify_email_page_generic_error": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan. Silakan coba lagi.",
    ),
    "verify_email_page_resend_button_title":
        MessageLookupByLibrary.simpleMessage("Kirim ulang"),
    "verify_email_page_reset_password_button_title":
        MessageLookupByLibrary.simpleMessage("Kembali ke halaman masuk"),
    "verify_email_page_reset_password_header":
        MessageLookupByLibrary.simpleMessage("Periksa email Anda"),
    "verify_email_page_reset_password_message_end":
        MessageLookupByLibrary.simpleMessage(
          ". Silakan ikuti tautan dalam 1 jam untuk membuat kata sandi baru.",
        ),
    "verify_email_page_reset_password_message_start":
        MessageLookupByLibrary.simpleMessage(
          "Kami telah mengirimkan konfirmasi pengaturan ulang kata sandi ke email Anda:",
        ),
    "verify_email_page_success_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "Periksa folder spam Anda juga. Jika Anda masih belum menerima pesan, harap verifikasi alamat email Anda.",
        ),
    "verify_email_page_success_dialog_title":
        MessageLookupByLibrary.simpleMessage("Tautan telah dikirim lagi"),
  };
}
