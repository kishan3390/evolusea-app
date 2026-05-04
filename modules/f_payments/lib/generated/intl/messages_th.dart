// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a th locale. All the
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
  String get localeName => 'th';

  static String m0(storeName) =>
      "แผนจะต่ออายุอัตโนมัติ ยกเลิกผ่านทาง ${storeName}";

  static String m1(price, period) => "${price} / ${period}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "google_play": MessageLookupByLibrary.simpleMessage("Google Play"),
    "payment_error_backend": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาดของเซิร์ฟเวอร์ กรุณาลองอีกครั้งภายหลัง",
    ),
    "payment_error_initialization": MessageLookupByLibrary.simpleMessage(
      "ไม่สามารถเริ่มต้นบริการการชำระเงินได้ กรุณาลองใหม่อีกครั้งในภายหลัง",
    ),
    "payment_error_network": MessageLookupByLibrary.simpleMessage(
      "ข้อผิดพลาดเกี่ยวกับเครือข่าย โปรดตรวจสอบการเชื่อมต่ออินเทอร์เน็ตแล้วลองอีกครั้ง",
    ),
    "payment_error_payment_pending": MessageLookupByLibrary.simpleMessage(
      "การชำระเงินของคุณอยู่ระหว่างดำเนินการ",
    ),
    "payment_error_product_already_purchased": MessageLookupByLibrary.simpleMessage(
      "คุณเป็นเจ้าของผลิตภัณฑ์นี้อยู่แล้ว โปรดกู้คืนการซื้อของคุณหากไม่พบผลิตภัณฑ์",
    ),
    "payment_error_product_not_available": MessageLookupByLibrary.simpleMessage(
      "ผลิตภัณฑ์นี้ไม่สามารถซื้อได้ในขณะนี้ โปรดลองอีกครั้งภายหลัง",
    ),
    "payment_error_products": MessageLookupByLibrary.simpleMessage(
      "ไม่สามารถโหลดสินค้าได้ โปรดตรวจสอบการเชื่อมต่อและลองอีกครั้ง",
    ),
    "payment_error_purchase_belongs_to_other_user":
        MessageLookupByLibrary.simpleMessage(
          "การซื้อนี้เป็นของบัญชีอื่น โปรดเข้าสู่ระบบด้วยบัญชีที่ถูกต้องหรือกู้คืนรายการซื้อ",
        ),
    "payment_error_purchase_cancelled": MessageLookupByLibrary.simpleMessage(
      "การซื้อถูกยกเลิก คุณไม่ถูกเรียกเก็บเงิน",
    ),
    "payment_error_purchase_generic": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาดขณะดำเนินการซื้อของคุณ โปรดลองอีกครั้ง",
    ),
    "payment_error_purchase_invalid": MessageLookupByLibrary.simpleMessage(
      "ไม่สามารถทำการซื้อได้สำเร็จ โปรดตรวจสอบวิธีการชำระเงินของคุณแล้วลองอีกครั้ง",
    ),
    "payment_error_purchase_not_allowed": MessageLookupByLibrary.simpleMessage(
      "การซื้อไม่ได้รับอนุญาตบนอุปกรณ์นี้ โปรดตรวจสอบการตั้งค่าอุปกรณ์ของคุณแล้วลองอีกครั้ง",
    ),
    "payment_error_receipt": MessageLookupByLibrary.simpleMessage(
      "เกิดปัญหากับใบเสร็จของคุณ โปรดลองกู้คืนการซื้อของคุณ",
    ),
    "payment_error_restore": MessageLookupByLibrary.simpleMessage(
      "ไม่สามารถกู้คืนการซื้อได้ โปรดลองอีกครั้งในภายหลัง",
    ),
    "payment_error_store": MessageLookupByLibrary.simpleMessage(
      "มีปัญหาในการเชื่อมต่อกับร้านค้า โปรดลองอีกครั้งในภายหลัง",
    ),
    "payment_error_unknown": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาดที่ไม่คาดคิด โปรดลองอีกครั้งในภายหลัง",
    ),
    "payment_error_user_identifier": MessageLookupByLibrary.simpleMessage(
      "มีปัญหากับบัญชีของคุณ กรุณาลองใหม่อีกครั้ง",
    ),
    "paywall_page_button_label": MessageLookupByLibrary.simpleMessage(
      "ไปพรีเมียม",
    ),
    "paywall_page_content_disclaimer": m0,
    "paywall_page_content_title": MessageLookupByLibrary.simpleMessage(
      "สิ่งที่คุณจะได้รับ:",
    ),
    "paywall_page_error_message": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาดขณะซื้อการสมัครสมาชิก",
    ),
    "paywall_page_header_chip_label": MessageLookupByLibrary.simpleMessage(
      "ระดับพรีเมียม",
    ),
    "paywall_page_header_description": MessageLookupByLibrary.simpleMessage(
      "ให้ความสมดุลและความสงบภายในกลายเป็นเพื่อนที่แท้จริงของคุณด้วยขั้นตอนที่ปรับให้เหมาะสมยิ่งขึ้นและการตรวจสุขภาพอย่างอ่อนโยน",
    ),
    "paywall_page_header_title": MessageLookupByLibrary.simpleMessage(
      "คำแนะนำที่เติบโตไปพร้อมกับคุณ",
    ),
    "paywall_page_price_per_period": m1,
    "paywall_page_restore_button_label": MessageLookupByLibrary.simpleMessage(
      "กู้คืนการซื้อ",
    ),
    "paywall_page_subscription_purchased_message":
        MessageLookupByLibrary.simpleMessage("ซื้อ Premium สําเร็จแล้ว!"),
    "paywall_page_subscription_purchased_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "ซื้อ Premium สําเร็จแล้ว แต่ยังไม่ได้ซิงค์ โปรดเริ่มแอปใหม่อีกครั้ง",
        ),
    "paywall_page_subscription_restored_message":
        MessageLookupByLibrary.simpleMessage("กู้คืนการสมัครสำเร็จแล้ว!"),
    "paywall_page_subscription_restored_message_but_not_synced":
        MessageLookupByLibrary.simpleMessage(
          "กู้คืนการสมัครสมาชิกสำเร็จแล้ว แต่ยังไม่ได้ซิงค์ โปรดเริ่มแอปใหม่",
        ),
    "paywall_page_subscription_restored_message_no_subscriptions":
        MessageLookupByLibrary.simpleMessage(
          "ไม่พบรายการที่ซื้อที่เข้าเกณฑ์สำหรับการกู้คืน",
        ),
    "premium_benefits_unlimited_chat_description":
        MessageLookupByLibrary.simpleMessage(
          "พูดคุยกับ AI Compass ได้ทุกเมื่อ",
        ),
    "premium_benefits_unlimited_chat_title":
        MessageLookupByLibrary.simpleMessage("ไม่จำกัดจำนวนแชท"),
    "premium_benefits_unlimited_journal_description":
        MessageLookupByLibrary.simpleMessage(
          "เขียนบันทึกได้มากเท่าที่คุณต้องการ",
        ),
    "premium_benefits_unlimited_journal_title":
        MessageLookupByLibrary.simpleMessage("ไม่จำกัดจำนวนบันทึก"),
    "premium_benefits_unlimited_quotes_description":
        MessageLookupByLibrary.simpleMessage(
          "สำรวจคำพูดทั้งหมดเพื่อรับแรงบันดาลใจอย่างรวดเร็ว",
        ),
    "premium_benefits_unlimited_quotes_title":
        MessageLookupByLibrary.simpleMessage("เข้าถึงคลังคำคม"),
    "premium_benefits_unlimited_vision_boards_description":
        MessageLookupByLibrary.simpleMessage("สร้างบอร์ดได้มากเท่าที่ต้องการ"),
    "premium_benefits_unlimited_vision_boards_title":
        MessageLookupByLibrary.simpleMessage("ไม่จำกัดวิชวลบอร์ด"),
    "premium_benefits_unlimited_wisdom_stories_description":
        MessageLookupByLibrary.simpleMessage(
          "อ่านเรื่องราวทั้งหมดที่คัดสรรมาเพื่อคุณโดยเฉพาะ",
        ),
    "premium_benefits_unlimited_wisdom_stories_title":
        MessageLookupByLibrary.simpleMessage(
          "เข้าถึงเรื่องราวภูมิปัญญาทั้งหมด",
        ),
  };
}
