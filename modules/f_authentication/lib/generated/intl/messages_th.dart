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

  static String m0(termsAndConditionsUrl, privacyPolicyUrl) =>
      "การใช้งานต่อไปหมายถึงคุณยอมรับ<a href=\'${termsAndConditionsUrl}\'>ข้อกำหนดและเงื่อนไข</a>และรับทราบว่าคุณได้อ่าน<a href=\'${privacyPolicyUrl}\'>นโยบายความเป็นส่วนตัว</a>ของเรา";

  static String m1(index) => "ขั้นตอนที่ 2 - รายการ ${index}";

  static String m2(privacyPolicyUrl, termsAndConditionsUrl) =>
      "ฉันยอมรับ<a href=\'${privacyPolicyUrl}\'>นโยบายความเป็นส่วนตัว</a>และ<a href=\'${termsAndConditionsUrl}\'>ข้อกำหนดและเงื่อนไข</a>ของ Evolusea";

  static String m3(count) =>
      "${Intl.plural(count, one: 'คุณสามารถส่งอีเมลได้อีกครั้งใน ${count} วินาที', other: 'คุณสามารถส่งอีเมลได้อีกครั้งใน ${count} วินาที')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลงชื่อเข้าใช้ด้วย Apple"),
    "change_password_page_button_save": MessageLookupByLibrary.simpleMessage(
      "บันทึกรหัสผ่านใหม่",
    ),
    "change_password_page_current_password_field_hint":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านปัจจุบัน"),
    "change_password_page_current_password_field_label":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านปัจจุบัน"),
    "change_password_page_description": MessageLookupByLibrary.simpleMessage(
      "โปรดกำหนดรหัสผ่านใหม่ รหัสผ่านใหม่จะใช้เมื่อลงชื่อเข้าใช้",
    ),
    "change_password_page_new_password_field_hint":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านใหม่"),
    "change_password_page_new_password_field_label":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านใหม่"),
    "change_password_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านของคุณถูกเปลี่ยนแล้ว"),
    "change_password_page_title": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนรหัสผ่าน",
    ),
    "delete_account_email_page_description": MessageLookupByLibrary.simpleMessage(
      "คุณแน่ใจหรือไม่ว่าต้องการลบบัญชีของคุณ? เมื่อลบแล้ว คุณจะไม่สามารถยกเลิกการดำเนินการนี้ได้ และคุณจะสูญเสียการเข้าถึงแอปพร้อมกับข้อมูลและการตั้งค่าที่คุณบันทึกไว้ทั้งหมด หากคุณต้องการดำเนินการต่อ โปรดป้อนรหัสผ่านของคุณในช่องด้านล่าง:",
    ),
    "delete_account_page_button": MessageLookupByLibrary.simpleMessage(
      "ลบบัญชี",
    ),
    "delete_account_page_confirm_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("ยกเลิก"),
    "delete_account_page_confirm_dialog_action_delete":
        MessageLookupByLibrary.simpleMessage("ลบ"),
    "delete_account_page_confirm_dialog_description":
        MessageLookupByLibrary.simpleMessage(
          "คุณแน่ใจหรือไม่ว่าต้องการลบบัญชีของคุณ?",
        ),
    "delete_account_page_confirm_dialog_title":
        MessageLookupByLibrary.simpleMessage("ลบบัญชี"),
    "delete_account_page_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "เกิดข้อผิดพลาดบางอย่าง โปรดลองอีกครั้งในภายหลัง",
        ),
    "delete_account_page_input_password_name":
        MessageLookupByLibrary.simpleMessage("รหัสผ่าน"),
    "delete_account_page_password_input_validation_password_invalid":
        MessageLookupByLibrary.simpleMessage("รหัสผ่านไม่ถูกต้อง"),
    "delete_account_page_success_snackbar_message":
        MessageLookupByLibrary.simpleMessage("บัญชีของคุณถูกลบแล้ว"),
    "delete_account_page_title": MessageLookupByLibrary.simpleMessage(
      "ลบบัญชี",
    ),
    "delete_account_page_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "ไม่สามารถดำเนินการคำขอของคุณได้ในขณะนี้ โปรดลองอีกครั้งในภายหลัง",
        ),
    "delete_account_page_user_mismatch_error_message":
        MessageLookupByLibrary.simpleMessage(
          "ข้อมูลรับรองที่ระบุไม่ตรงกับผู้ใช้ที่ล็อกอินอยู่ในปัจจุบัน โปรดลองอีกครั้งด้วยข้อมูลรับรองที่ถูกต้อง",
        ),
    "delete_account_provider_page_description":
        MessageLookupByLibrary.simpleMessage(
          "การลบบัญชีอาจต้องมีการยืนยันตัวตนอีกครั้ง หากคุณต้องการดำเนินการลบบัญชีต่อ โปรดคลิกปุ่มด้านล่าง",
        ),
    "email_taken_error_message": MessageLookupByLibrary.simpleMessage(
      "อีเมลนี้ถูกใช้ไปแล้ว",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลงชื่อเข้าใช้ด้วย Google"),
    "incorrect_password_message": MessageLookupByLibrary.simpleMessage(
      "รหัสผ่านไม่ตรงตามข้อกำหนด",
    ),
    "landing_page_accept_legal_disclaimer": m0,
    "landing_page_description": MessageLookupByLibrary.simpleMessage(
      "หายใจเข้าลึกๆ และอยู่กับความใส่ใจตัวเองและการเติบโตของตนเองอย่างมีสติในขณะที่คุณอยู่ พร้อมที่จะเริ่มต้นก้าวเล็กๆ แล้วใช่ไหม?",
    ),
    "landing_page_header": MessageLookupByLibrary.simpleMessage(
      "พื้นที่ที่เงียบสงบเพื่อเริ่มต้น",
    ),
    "landing_page_login_button_label": MessageLookupByLibrary.simpleMessage(
      "เข้าสู่ระบบ",
    ),
    "landing_page_or_label": MessageLookupByLibrary.simpleMessage("หรือ"),
    "landing_page_register_button_label": MessageLookupByLibrary.simpleMessage(
      "ลงทะเบียน",
    ),
    "language_selection_page_continue_button_label":
        MessageLookupByLibrary.simpleMessage("ดำเนินต่อไป"),
    "language_selection_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "เราจะใช้การตั้งค่านี้ในทุกส่วนของแอปพลิเคชัน คุณสามารถเปลี่ยนแปลงได้ตลอดเวลา",
    ),
    "language_selection_page_title": MessageLookupByLibrary.simpleMessage(
      "มาเริ่มต้นด้วยภาษาของคุณ",
    ),
    "login_page_email_field_hint": MessageLookupByLibrary.simpleMessage(
      "ป้อนที่อยู่อีเมลของคุณ",
    ),
    "login_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "อีเมล",
    ),
    "login_page_password_field_hint": MessageLookupByLibrary.simpleMessage(
      "ป้อนรหัสผ่านของคุณ",
    ),
    "login_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "รหัสผ่าน",
    ),
    "login_page_reset_password_description":
        MessageLookupByLibrary.simpleMessage("ลืมรหัสผ่านใช่ไหม"),
    "login_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "เข้าสู่ระบบ",
    ),
    "login_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "ก้าวเล็กๆ สู่การเริ่มต้น",
    ),
    "login_page_title": MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบ"),
    "password_empty_validation_message": MessageLookupByLibrary.simpleMessage(
      "ช่องรหัสผ่านต้องไม่ว่างเปล่า",
    ),
    "password_too_short_validation_message":
        MessageLookupByLibrary.simpleMessage(
          "รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร",
        ),
    "personal_data_onboarding_page_field_name":
        MessageLookupByLibrary.simpleMessage("ชื่อ"),
    "personal_data_onboarding_page_field_surname":
        MessageLookupByLibrary.simpleMessage("นามสกุล"),
    "personal_data_onboarding_page_step_2": m1,
    "personal_data_onboarding_page_step_3":
        MessageLookupByLibrary.simpleMessage("ขั้นตอนที่ 3"),
    "personal_data_onboarding_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "บันทึกรายละเอียดส่วนตัวเรียบร้อยแล้ว!",
        ),
    "reauthenticate_popup_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "มีบางอย่างผิดพลาด ลองใหม่อีกครั้งในภายหลัง",
        ),
    "reauthenticate_popup_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "ไม่สามารถดำเนินการตามคำขอของคุณได้ในขณะนี้ โปรดลองอีกครั้งในภายหลัง",
        ),
    "reauthenticate_popup_wrong_password_error_message":
        MessageLookupByLibrary.simpleMessage(
          "อีเมลหรือรหัสผ่านไม่ถูกต้อง โปรดลองอีกครั้ง",
        ),
    "register_page_accept_legal_disclaimer": m2,
    "register_page_accept_legal_disclaimer_conjunction":
        MessageLookupByLibrary.simpleMessage("และ"),
    "register_page_accept_legal_disclaimer_end":
        MessageLookupByLibrary.simpleMessage("."),
    "register_page_accept_legal_disclaimer_error_message":
        MessageLookupByLibrary.simpleMessage("โปรดยอมรับเพื่อดำเนินการต่อ"),
    "register_page_accept_legal_disclaimer_privacy_policy":
        MessageLookupByLibrary.simpleMessage("นโยบายความเป็นส่วนตัว"),
    "register_page_accept_legal_disclaimer_start":
        MessageLookupByLibrary.simpleMessage("ฉันยอมรับ Evolusea\'s"),
    "register_page_accept_legal_disclaimer_terms_and_conditions":
        MessageLookupByLibrary.simpleMessage("ข้อกำหนดและเงื่อนไข"),
    "register_page_email_field_label": MessageLookupByLibrary.simpleMessage(
      "อีเมล",
    ),
    "register_page_password_field_label": MessageLookupByLibrary.simpleMessage(
      "รหัสผ่าน",
    ),
    "register_page_password_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage(
          "ต้องมีตัวอักษรพิมพ์เล็กอย่างน้อยหนึ่งตัว",
        ),
    "register_page_password_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("มีตัวเลขอย่างน้อยหนึ่งตัว"),
    "register_page_password_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage("อักขระพิเศษอย่างน้อยหนึ่งตัว"),
    "register_page_password_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage("อย่างน้อยหนึ่งตัวอักษรพิมพ์ใหญ่"),
    "register_page_password_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("ขั้นต่ำ 8 ตัวอักษร"),
    "register_page_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "สร้างบัญชี",
    ),
    "register_page_subtitle": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลไม่กี่อย่าง แล้วคุณก็จะเข้าสู่ระบบได้เลย เราจะแนะนำคุณเอง",
    ),
    "register_page_title": MessageLookupByLibrary.simpleMessage("สร้างบัญชี"),
    "reset_password_generic_error_message":
        MessageLookupByLibrary.simpleMessage(
          "เกิดข้อผิดพลาดบางอย่าง โปรดลองอีกครั้งในภายหลัง",
        ),
    "reset_password_page_description": MessageLookupByLibrary.simpleMessage(
      "ป้อนอีเมลที่เชื่อมโยงกับบัญชีของคุณ แล้วเราจะส่งข้อความพร้อมคำแนะนำในการรีเซ็ตรหัสผ่านของคุณไปให้",
    ),
    "reset_password_page_email_field_hint":
        MessageLookupByLibrary.simpleMessage("ป้อนที่อยู่อีเมลของคุณ"),
    "reset_password_page_email_field_label":
        MessageLookupByLibrary.simpleMessage("อีเมล"),
    "reset_password_page_error_snack_bar_message":
        MessageLookupByLibrary.simpleMessage("รอสักครู่ก่อนส่งอีเมลอีกครั้ง"),
    "reset_password_page_header": MessageLookupByLibrary.simpleMessage(
      "รีเซ็ตรหัสผ่าน",
    ),
    "reset_password_page_submit_button_label":
        MessageLookupByLibrary.simpleMessage("รีเซ็ตรหัสผ่าน"),
    "reset_password_page_success_snack_bar_message":
        MessageLookupByLibrary.simpleMessage(
          "มีการส่งลิงก์รีเซ็ตรหัสผ่านแล้ว ตรวจสอบอีเมลของคุณ",
        ),
    "reset_password_too_many_requests_error_message":
        MessageLookupByLibrary.simpleMessage(
          "ไม่สามารถดำเนินการตามคำขอของคุณได้ในขณะนี้ โปรดลองอีกครั้งในภายหลัง",
        ),
    "verify_email_dialog_button_ok": MessageLookupByLibrary.simpleMessage(
      "ตกลง",
    ),
    "verify_email_page_button_send_again_with_delay": m3,
    "verify_email_page_check_spam_label": MessageLookupByLibrary.simpleMessage(
      "โปรดตรวจสอบสแปมของคุณหรือ",
    ),
    "verify_email_page_email_failed": MessageLookupByLibrary.simpleMessage(
      "ไม่สามารถส่งอีเมลได้ โปรดลองอีกครั้ง",
    ),
    "verify_email_page_email_not_received_label":
        MessageLookupByLibrary.simpleMessage("ไม่ได้รับอีเมลใช่หรือไม่"),
    "verify_email_page_email_sent": MessageLookupByLibrary.simpleMessage(
      "ส่งอีเมลสำเร็จแล้ว",
    ),
    "verify_email_page_email_verification_header":
        MessageLookupByLibrary.simpleMessage("ยืนยันที่อยู่อีเมลของคุณ"),
    "verify_email_page_email_verification_message_end":
        MessageLookupByLibrary.simpleMessage(
          "โปรดคลิกที่ลิงก์เพื่อดำเนินการสร้างโปรไฟล์ต่อ",
        ),
    "verify_email_page_email_verification_message_start":
        MessageLookupByLibrary.simpleMessage(
          "เราได้ส่งการยืนยันการลงทะเบียนไปยังอีเมลของคุณ:",
        ),
    "verify_email_page_generic_error": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาดบางอย่าง โปรดลองอีกครั้ง",
    ),
    "verify_email_page_resend_button_title":
        MessageLookupByLibrary.simpleMessage("ส่งอีกครั้ง"),
    "verify_email_page_reset_password_button_title":
        MessageLookupByLibrary.simpleMessage("กลับสู่หน้าเข้าสู่ระบบ"),
    "verify_email_page_reset_password_header":
        MessageLookupByLibrary.simpleMessage("ตรวจสอบอีเมลของคุณ"),
    "verify_email_page_reset_password_message_end":
        MessageLookupByLibrary.simpleMessage(
          "โปรดดำเนินการตามลิงก์ภายใน 1 ชั่วโมงเพื่อสร้างรหัสผ่านใหม่",
        ),
    "verify_email_page_reset_password_message_start":
        MessageLookupByLibrary.simpleMessage(
          "เราได้ส่งการยืนยันการรีเซ็ตรหัสผ่านไปยังอีเมลของคุณ:",
        ),
    "verify_email_page_success_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "โปรดตรวจสอบโฟลเดอร์สแปมของคุณด้วย หากคุณยังไม่ได้รับข้อความ โปรดยืนยันที่อยู่อีเมลของคุณ",
        ),
    "verify_email_page_success_dialog_title":
        MessageLookupByLibrary.simpleMessage("ลิงก์ถูกส่งอีกครั้งแล้ว"),
  };
}
