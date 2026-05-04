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

  static String m0(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'รายการ', other: 'รายการ')} แสดงแล้ว";

  static String m1(currentStep, totalSteps) =>
      "ขั้นตอนที่ ${currentStep}/${totalSteps}";

  static String m2(url) =>
      "ไม่สามารถเปิดเบราว์เซอร์ภายนอกสำหรับ URL ที่ระบุได้: ${url}\nคัดลอกที่อยู่เว็บไซต์ไปยังคลิปบอร์ดแล้ว โปรดเปิดด้วยตนเอง";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "apple_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลงชื่อเข้าใช้ด้วย Apple"),
    "belief_system_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "ยืนยัน",
    ),
    "belief_system_modal_title": MessageLookupByLibrary.simpleMessage(
      "เลือกชุดความเชื่อ",
    ),
    "belief_system_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "ระบบความเชื่อที่เลือกไว้",
    ),
    "country_code_modal_button_label": MessageLookupByLibrary.simpleMessage(
      "ยืนยัน",
    ),
    "country_code_modal_no_results_subtitle":
        MessageLookupByLibrary.simpleMessage(
          "ตรวจสอบชื่อประเทศที่คุณพิมพ์ หรือลองค้นหาประเทศอื่น",
        ),
    "country_code_modal_no_results_title": MessageLookupByLibrary.simpleMessage(
      "ไม่พบผลลัพธ์",
    ),
    "country_code_modal_search_hint": MessageLookupByLibrary.simpleMessage(
      "ค้นหาประเทศของคุณ",
    ),
    "country_code_modal_title": MessageLookupByLibrary.simpleMessage(
      "เลือกประเทศ",
    ),
    "country_code_snackbar_title": MessageLookupByLibrary.simpleMessage(
      "เลือกประเทศแล้ว",
    ),
    "date_picker_button_label": MessageLookupByLibrary.simpleMessage(
      "ยืนยันวันที่",
    ),
    "date_picker_title": MessageLookupByLibrary.simpleMessage("เลือกวันที่"),
    "dor_error_box_message": MessageLookupByLibrary.simpleMessage(
      "เกิดข้อผิดพลาด",
    ),
    "dor_error_box_retry_button_label": MessageLookupByLibrary.simpleMessage(
      "ลองอีกครั้ง",
    ),
    "dor_loading_box_accessibility_label": MessageLookupByLibrary.simpleMessage(
      "กำลังโหลดแอนิเมชัน",
    ),
    "dor_paginated_page_items_counter": m0,
    "dor_step_indicator_subpage_back": MessageLookupByLibrary.simpleMessage(
      "ย้อนกลับ",
    ),
    "dor_step_indicator_subpage_complete": MessageLookupByLibrary.simpleMessage(
      "เสร็จสมบูรณ์",
    ),
    "dor_step_indicator_subpage_continue": MessageLookupByLibrary.simpleMessage(
      "ดำเนินการต่อ",
    ),
    "dor_step_indicator_subpage_finish": MessageLookupByLibrary.simpleMessage(
      "เสร็จสิ้น",
    ),
    "dor_step_indicator_subpage_next": MessageLookupByLibrary.simpleMessage(
      "ถัดไป",
    ),
    "dor_step_indicator_subpage_step_count": m1,
    "dor_top_app_bar_close_icon_label": MessageLookupByLibrary.simpleMessage(
      "ปิด",
    ),
    "dor_top_app_bar_navigate_before_label":
        MessageLookupByLibrary.simpleMessage("ย้อนกลับ"),
    "generic_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "มีบางอย่างผิดพลาด",
    ),
    "generic_language_name_english": MessageLookupByLibrary.simpleMessage(
      "ภาษาอังกฤษ",
    ),
    "generic_language_name_indonesian": MessageLookupByLibrary.simpleMessage(
      "อินโดนีเซีย",
    ),
    "generic_language_name_thai": MessageLookupByLibrary.simpleMessage("ไทย"),
    "go_premium_banner_title": MessageLookupByLibrary.simpleMessage(
      "คุณใช้แผนฟรีครบตามขีดจำกัดรายวันแล้ว",
    ),
    "go_premium_banner_title_bold": MessageLookupByLibrary.simpleMessage(
      "เป็นพรีเมียม",
    ),
    "google_sign_in_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลงชื่อเข้าใช้ด้วย Google"),
    "mood_bottom_sheet_button_label": MessageLookupByLibrary.simpleMessage(
      "ยืนยันอารมณ์",
    ),
    "mood_bottom_sheet_title": MessageLookupByLibrary.simpleMessage(
      "เลือกอารมณ์",
    ),
    "note_list_tile_title": MessageLookupByLibrary.simpleMessage("เลือกมู้ด:"),
    "password_validation_rule_min_1_lowercase_letter":
        MessageLookupByLibrary.simpleMessage("อย่างน้อยหนึ่งตัวอักษรพิมพ์เล็ก"),
    "password_validation_rule_min_1_number":
        MessageLookupByLibrary.simpleMessage("อย่างน้อยหนึ่งตัวเลข"),
    "password_validation_rule_min_1_special_character":
        MessageLookupByLibrary.simpleMessage("อักขระพิเศษอย่างน้อยหนึ่งตัว"),
    "password_validation_rule_min_1_uppercase_letter":
        MessageLookupByLibrary.simpleMessage(
          "อย่างน้อยหนึ่งตัวอักษรตัวพิมพ์ใหญ่",
        ),
    "password_validation_rule_min_8_characters":
        MessageLookupByLibrary.simpleMessage("อักขระขั้นต่ำ 8 ตัว"),
    "path_action_complete_label": MessageLookupByLibrary.simpleMessage(
      "เสร็จสมบูรณ์",
    ),
    "path_action_restore_label": MessageLookupByLibrary.simpleMessage("กู้คืน"),
    "path_details_page_awaiting_path_status_label":
        MessageLookupByLibrary.simpleMessage("รออยู่"),
    "path_details_page_completed_path_status_label":
        MessageLookupByLibrary.simpleMessage("เสร็จสมบูรณ์"),
    "path_details_page_overdue_path_status_label":
        MessageLookupByLibrary.simpleMessage("เลยกำหนด"),
    "path_item_tap_hint": MessageLookupByLibrary.simpleMessage(
      "แสดงรายละเอียดของเส้นทาง",
    ),
    "time_to_read_10_minutes": MessageLookupByLibrary.simpleMessage("10 นาที"),
    "time_to_read_20_minutes": MessageLookupByLibrary.simpleMessage("20 นาที"),
    "time_to_read_5_minutes": MessageLookupByLibrary.simpleMessage("5 นาที"),
    "time_to_read_over_20_minutes": MessageLookupByLibrary.simpleMessage(
      "มากกว่า 20 นาที",
    ),
    "webview_page_error_message": MessageLookupByLibrary.simpleMessage(
      "มีบางอย่างผิดพลาด",
    ),
    "webview_page_failed_to_load_website_message": m2,
    "webview_page_no_internet_connection_message":
        MessageLookupByLibrary.simpleMessage("ไม่มีการเชื่อมต่ออินเทอร์เน็ต"),
    "webview_page_webview_unavailable_message":
        MessageLookupByLibrary.simpleMessage(
          "ไม่สามารถแสดงเนื้อหาในแอปได้ กำลังเปลี่ยนเส้นทางไปยังเบราว์เซอร์ภายนอก",
        ),
  };
}
