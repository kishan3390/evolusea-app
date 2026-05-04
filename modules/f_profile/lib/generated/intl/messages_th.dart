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

  static String m0(version) => "เวอร์ชัน ${version}";

  static String m1(maxLength) => "สูงสุด ${maxLength} ตัวอักษร";

  static String m2(maxLength) => "สูงสุด ${maxLength} ตัวอักษร";

  static String m3(name, surname) => "${name} ${surname}";

  static String m4(storeName) =>
      "ไม่สามารถเปิดหน้าการสมัครสมาชิกของร้านค้าได้ โปรดไปที่ ${storeName} เพื่อจัดการการสมัครสมาชิกของคุณ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_version": m0,
    "belief_system_header_label": MessageLookupByLibrary.simpleMessage(
      "ระบบความเชื่อ",
    ),
    "change_compass_personality_page_error":
        MessageLookupByLibrary.simpleMessage(
          "การเปลี่ยนบุคลิกภาพ Compass ล้มเหลว โปรดลองอีกครั้ง",
        ),
    "change_compass_personality_page_retry":
        MessageLookupByLibrary.simpleMessage("ลองอีกครั้ง"),
    "change_compass_personality_page_save_button":
        MessageLookupByLibrary.simpleMessage("บันทึกการเปลี่ยนแปลง"),
    "change_compass_personality_page_success":
        MessageLookupByLibrary.simpleMessage(
          "คุณได้เปลี่ยนบุคลิกของ Compass แล้ว",
        ),
    "change_compass_personality_page_title":
        MessageLookupByLibrary.simpleMessage("โทนเสียงของ Compass"),
    "change_goal_page_error": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนเป้าหมายไม่สำเร็จ โปรดลองอีกครั้ง",
    ),
    "change_goal_page_retry": MessageLookupByLibrary.simpleMessage(
      "ลองอีกครั้ง",
    ),
    "change_goal_page_save_button": MessageLookupByLibrary.simpleMessage(
      "บันทึกการเปลี่ยนแปลง",
    ),
    "change_goal_page_success": MessageLookupByLibrary.simpleMessage(
      "คุณเปลี่ยนเป้าหมายของคุณแล้ว",
    ),
    "change_goal_page_title": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนเป้าหมายของคุณ",
    ),
    "country_header_label": MessageLookupByLibrary.simpleMessage("ประเทศ"),
    "edit_personal_data_page_about_you_helper": m1,
    "edit_personal_data_page_about_you_hint":
        MessageLookupByLibrary.simpleMessage("นี่คือตัวอย่างคำอธิบายของฉัน"),
    "edit_personal_data_page_about_you_label":
        MessageLookupByLibrary.simpleMessage("เกี่ยวกับคุณ (ไม่บังคับ)"),
    "edit_personal_data_page_belief_system_label":
        MessageLookupByLibrary.simpleMessage("ระบบความเชื่อ"),
    "edit_personal_data_page_country_label":
        MessageLookupByLibrary.simpleMessage("ประเทศ"),
    "edit_personal_data_page_error": MessageLookupByLibrary.simpleMessage(
      "อัปเดตข้อมูลส่วนตัวไม่สำเร็จ โปรดลองอีกครั้ง",
    ),
    "edit_personal_data_page_retry": MessageLookupByLibrary.simpleMessage(
      "ลองอีกครั้ง",
    ),
    "edit_personal_data_page_save_button": MessageLookupByLibrary.simpleMessage(
      "บันทึกการเปลี่ยนแปลง",
    ),
    "edit_personal_data_page_success": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลส่วนตัวได้รับการอัปเดตแล้ว",
    ),
    "edit_personal_data_page_title": MessageLookupByLibrary.simpleMessage(
      "แก้ไขข้อมูลส่วนตัว",
    ),
    "edit_personal_data_page_username_helper": m2,
    "edit_personal_data_page_username_label":
        MessageLookupByLibrary.simpleMessage("ชื่อผู้ใช้"),
    "invalid_username_message": MessageLookupByLibrary.simpleMessage(
      "อนุญาตให้ใช้ตัวอักษรภาษาอังกฤษ ตัวเลข ตัวอักษรภาษาไทย, _ และ - ได้สูงสุด 30 ตัวอักษร และต้องไม่เริ่มต้นด้วย _ หรือ -",
    ),
    "logged_out_failure_message": MessageLookupByLibrary.simpleMessage(
      "คุณถูกออกจากระบบแล้ว แต่เกิดข้อผิดพลาดขึ้น",
    ),
    "logged_out_success_message": MessageLookupByLibrary.simpleMessage(
      "คุณออกจากระบบสำเร็จแล้ว",
    ),
    "personal_details_page_button_save": MessageLookupByLibrary.simpleMessage(
      "บันทึกการเปลี่ยนแปลง",
    ),
    "personal_details_page_description": MessageLookupByLibrary.simpleMessage(
      "คำอธิบายข้อมูลส่วนบุคคล",
    ),
    "personal_details_page_field_birth_date":
        MessageLookupByLibrary.simpleMessage("วันเกิด"),
    "personal_details_page_field_name": MessageLookupByLibrary.simpleMessage(
      "ชื่อ",
    ),
    "personal_details_page_field_surname": MessageLookupByLibrary.simpleMessage(
      "นามสกุล",
    ),
    "personal_details_page_success_snackbar":
        MessageLookupByLibrary.simpleMessage(
          "บันทึกรายละเอียดส่วนตัวสำเร็จแล้ว!",
        ),
    "personal_details_page_title": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลส่วนตัว",
    ),
    "profile_page_app_store": MessageLookupByLibrary.simpleMessage("App Store"),
    "profile_page_change_goal": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนเป้าหมายของคุณ",
    ),
    "profile_page_change_password": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนรหัสผ่าน",
    ),
    "profile_page_change_password_success":
        MessageLookupByLibrary.simpleMessage("เปลี่ยนรหัสผ่านสำเร็จแล้ว"),
    "profile_page_compass_tone": MessageLookupByLibrary.simpleMessage(
      "เปลี่ยนโทนเสียงเข็มทิศ AI",
    ),
    "profile_page_contact": MessageLookupByLibrary.simpleMessage("ติดต่อ"),
    "profile_page_delete_account": MessageLookupByLibrary.simpleMessage(
      "ลบบัญชี",
    ),
    "profile_page_formated_username": m3,
    "profile_page_google_play": MessageLookupByLibrary.simpleMessage(
      "Google Play",
    ),
    "profile_page_licenses": MessageLookupByLibrary.simpleMessage("ใบอนุญาต"),
    "profile_page_logout": MessageLookupByLibrary.simpleMessage("ออกจากระบบ"),
    "profile_page_logout_confirmation_cancel":
        MessageLookupByLibrary.simpleMessage("ยกเลิก"),
    "profile_page_logout_confirmation_confirm":
        MessageLookupByLibrary.simpleMessage("ออกจากระบบ"),
    "profile_page_logout_confirmation_message":
        MessageLookupByLibrary.simpleMessage(
          "คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?",
        ),
    "profile_page_logout_confirmation_title":
        MessageLookupByLibrary.simpleMessage("ออกจากระบบ"),
    "profile_page_notifications": MessageLookupByLibrary.simpleMessage(
      "การแจ้งเตือน",
    ),
    "profile_page_open_store_error": m4,
    "profile_page_personal_data": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลส่วนตัว",
    ),
    "profile_page_premium": MessageLookupByLibrary.simpleMessage(
      "รับคำแนะนำแบบพรีเมียม",
    ),
    "profile_page_premium_button_label": MessageLookupByLibrary.simpleMessage(
      "รับคำแนะนำแบบพรีเมียม",
    ),
    "profile_page_premium_manage_button_label":
        MessageLookupByLibrary.simpleMessage("จัดการพรีเมียม"),
    "profile_page_privacy_policy": MessageLookupByLibrary.simpleMessage(
      "นโยบายความเป็นส่วนตัว",
    ),
    "profile_page_terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "ข้อกำหนดและเงื่อนไข",
    ),
    "profile_page_theme_switcher_title": MessageLookupByLibrary.simpleMessage(
      "โหมดมืด",
    ),
    "profile_page_title": MessageLookupByLibrary.simpleMessage("การตั้งค่า"),
  };
}
