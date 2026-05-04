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

  static String m0(storeName) =>
      "Paket diperbarui secara otomatis. Batalkan melalui ${storeName}";

  static String m1(price, period) => "${price} / ${period}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "google_play": MessageLookupByLibrary.simpleMessage("Google Play"),
    "payment_error_backend": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan server. Silakan coba lagi nanti.",
    ),
    "payment_error_initialization": MessageLookupByLibrary.simpleMessage(
      "Layanan pembayaran tidak dapat diinisialisasi. Silakan coba lagi nanti.",
    ),
    "payment_error_network": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan jaringan. Mohon periksa koneksi internet Anda dan coba lagi.",
    ),
    "payment_error_payment_pending": MessageLookupByLibrary.simpleMessage(
      "Pembayaran Anda tertunda.",
    ),
    "payment_error_product_already_purchased": MessageLookupByLibrary.simpleMessage(
      "Anda sudah memiliki produk ini. Harap pulihkan pembelian Anda jika Anda tidak melihatnya.",
    ),
    "payment_error_product_not_available": MessageLookupByLibrary.simpleMessage(
      "Produk ini tidak tersedia untuk dibeli saat ini. Silakan coba lagi nanti.",
    ),
    "payment_error_products": MessageLookupByLibrary.simpleMessage(
      "Gagal memuat produk. Mohon periksa koneksi Anda dan coba lagi.",
    ),
    "payment_error_purchase_belongs_to_other_user":
        MessageLookupByLibrary.simpleMessage(
          "Pembelian ini milik akun lain. Mohon masuk dengan akun yang benar atau pulihkan pembelian.",
        ),
    "payment_error_purchase_cancelled": MessageLookupByLibrary.simpleMessage(
      "Pembelian dibatalkan. Anda tidak dikenakan biaya.",
    ),
    "payment_error_purchase_generic": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan saat memproses pembelian Anda. Silakan coba lagi.",
    ),
    "payment_error_purchase_invalid": MessageLookupByLibrary.simpleMessage(
      "Pembelian tidak dapat diselesaikan. Harap periksa metode pembayaran Anda dan coba lagi.",
    ),
    "payment_error_purchase_not_allowed": MessageLookupByLibrary.simpleMessage(
      "Pembelian tidak diizinkan di perangkat ini. Harap periksa pengaturan perangkat Anda dan coba lagi.",
    ),
    "payment_error_receipt": MessageLookupByLibrary.simpleMessage(
      "Terjadi masalah dengan tanda terima Anda. Coba pulihkan pembelian Anda.",
    ),
    "payment_error_restore": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memulihkan pembelian. Coba lagi nanti.",
    ),
    "payment_error_store": MessageLookupByLibrary.simpleMessage(
      "Ada masalah saat menghubungkan ke toko. Silakan coba lagi nanti.",
    ),
    "payment_error_unknown": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan tak terduga. Silakan coba lagi nanti.",
    ),
    "payment_error_user_identifier": MessageLookupByLibrary.simpleMessage(
      "Terjadi masalah dengan akun Anda. Silakan coba lagi.",
    ),
    "paywall_page_button_label": MessageLookupByLibrary.simpleMessage(
      "Berlangganan Premium",
    ),
    "paywall_page_content_disclaimer": m0,
    "paywall_page_content_title": MessageLookupByLibrary.simpleMessage(
      "Apa yang akan kamu dapatkan:",
    ),
    "paywall_page_error_message": MessageLookupByLibrary.simpleMessage(
      "Terjadi kesalahan saat membeli langganan",
    ),
    "paywall_page_header_chip_label": MessageLookupByLibrary.simpleMessage(
      "Premium",
    ),
    "paywall_page_header_description": MessageLookupByLibrary.simpleMessage(
      "Biarkan keseimbangan dan kedamaian batin menjadi teman sejatimu dengan langkah-langkah yang lebih disesuaikan dan pemeriksaan yang lembut.",
    ),
    "paywall_page_header_title": MessageLookupByLibrary.simpleMessage(
      "Panduan yang tumbuh bersama Anda",
    ),
    "paywall_page_price_per_period": m1,
    "paywall_page_restore_button_label": MessageLookupByLibrary.simpleMessage(
      "Pulihkan pembelian",
    ),
    "paywall_page_subscription_purchased_message":
        MessageLookupByLibrary.simpleMessage("Premium berhasil dibeli!"),
    "paywall_page_subscription_purchased_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "Premium berhasil dibeli, tetapi belum disinkronkan. Mohon mulai ulang aplikasi.",
        ),
    "paywall_page_subscription_restored_message":
        MessageLookupByLibrary.simpleMessage("Langganan berhasil dipulihkan!"),
    "paywall_page_subscription_restored_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "Langganan berhasil dipulihkan, tetapi tidak disinkronkan. Silakan mulai ulang aplikasi.",
        ),
    "paywall_page_subscription_restored_message_no_subscriptions":
        MessageLookupByLibrary.simpleMessage(
          "Tidak ditemukan pembelian yang memenuhi syarat untuk dipulihkan.",
        ),
    "premium_benefits_unlimited_chat_description":
        MessageLookupByLibrary.simpleMessage(
          "Bicara dengan AI Compass kapan saja",
        ),
    "premium_benefits_unlimited_chat_title":
        MessageLookupByLibrary.simpleMessage("Tidak ada batasan obrolan"),
    "premium_benefits_unlimited_journal_description":
        MessageLookupByLibrary.simpleMessage(
          "Tulis catatan sebanyak yang Anda suka",
        ),
    "premium_benefits_unlimited_journal_title":
        MessageLookupByLibrary.simpleMessage("Tidak ada batasan jurnal"),
    "premium_benefits_unlimited_quotes_description":
        MessageLookupByLibrary.simpleMessage(
          "Jelajahi semua kutipan untuk inspirasi cepat",
        ),
    "premium_benefits_unlimited_quotes_title":
        MessageLookupByLibrary.simpleMessage(
          "Dapatkan akses ke perpustakaan kutipan",
        ),
    "premium_benefits_unlimited_vision_boards_description":
        MessageLookupByLibrary.simpleMessage(
          "Buat papan sebanyak yang Anda butuhkan",
        ),
    "premium_benefits_unlimited_vision_boards_title":
        MessageLookupByLibrary.simpleMessage("Tidak ada batas papan visi"),
    "premium_benefits_unlimited_wisdom_stories_description":
        MessageLookupByLibrary.simpleMessage(
          "Baca semua kisah, disesuaikan untuk Anda",
        ),
    "premium_benefits_unlimited_wisdom_stories_title":
        MessageLookupByLibrary.simpleMessage(
          "Dapatkan akses ke semua kisah kebijaksanaan",
        ),
  };
}
