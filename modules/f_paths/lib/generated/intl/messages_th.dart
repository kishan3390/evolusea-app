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

  static String m0(maxLength) =>
      "${Intl.plural(maxLength, one: 'สูงสุด ${maxLength} ตัวอักษร', other: 'สูงสุด ${maxLength} ตัวอักษร')}";

  static String m1(maxLength) =>
      "${Intl.plural(maxLength, one: 'สูงสุด ${maxLength} ตัวอักษร', other: 'สูงสุด ${maxLength} ตัวอักษร')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "edit_path_page_title": MessageLookupByLibrary.simpleMessage("แก้ไขพาธ"),
    "new_path_form_date_field_hint": MessageLookupByLibrary.simpleMessage(
      "เลือกวันที่ของการดำเนินการของคุณ",
    ),
    "new_path_form_date_field_label": MessageLookupByLibrary.simpleMessage(
      "วันที่เสร็จสิ้น",
    ),
    "new_path_form_description_field_helper": m0,
    "new_path_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "ป้อนข้อมูลบางอย่างเกี่ยวกับการดำเนินการใหม่ของคุณ",
        ),
    "new_path_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("คำอธิบาย (ไม่บังคับ)"),
    "new_path_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "บันทึกการดำเนินการใหม่",
    ),
    "new_path_form_title_field_helper": m1,
    "new_path_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "ป้อนชื่อการดำเนินการของคุณ",
    ),
    "new_path_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "หัวข้อ",
    ),
    "new_path_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("แปลต่อ"),
    "new_path_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ทิ้งไป"),
    "new_path_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "ถ้าคุณทำตอนนี้ ข้อมูลที่ป้อนจะหายไป คุณสามารถแก้ไขต่อไปได้แทน",
        ),
    "new_path_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("ละทิ้งการดำเนินการนี้?"),
    "new_path_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("แก้ไขต่อไป"),
    "new_path_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ยกเลิก"),
    "new_path_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "หากทำเช่นนั้น การแก้ไขของคุณจะหายไป คุณสามารถแก้ไขต่อไปได้แทน",
        ),
    "new_path_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("ออกโดยไม่บันทึกหรือไม่?"),
    "new_path_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "อัปเดตการดำเนินการ",
    ),
    "new_path_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "มีปัญหาในการเพิ่มการดำเนินการของคุณ",
        ),
    "new_path_page_title": MessageLookupByLibrary.simpleMessage(
      "เพิ่มการดำเนินการ",
    ),
    "new_path_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("ปิด"),
    "path_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "เพิ่มเส้นทางสำเร็จแล้ว",
    ),
    "path_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "ลบเส้นทางสำเร็จแล้ว",
    ),
    "path_details_page_complete_path_button_label":
        MessageLookupByLibrary.simpleMessage("สมบูรณ์"),
    "path_details_page_delete_path_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลบ"),
    "path_details_page_delete_path_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("ยกเลิก"),
    "path_details_page_delete_path_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ยืนยัน"),
    "path_details_page_delete_path_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "เมื่อนำออกแล้ว ระบบจะไม่แสดงในบันทึกของคุณ และคุณไม่สามารถยกเลิกการดำเนินการนี้ได้",
        ),
    "path_details_page_delete_path_dialog_title":
        MessageLookupByLibrary.simpleMessage("ลบเส้นทางนี้หรือไม่?"),
    "path_details_page_edit_path_button_label":
        MessageLookupByLibrary.simpleMessage("แก้ไข"),
    "path_details_page_restore_path_button_label":
        MessageLookupByLibrary.simpleMessage("กู้คืน"),
    "path_error_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "เกิดปัญหาเกี่ยวกับพาธของคุณ",
    ),
    "path_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "อัปเดตเส้นทางเรียบร้อยแล้ว",
    ),
    "paths_tab_add_path_button_label": MessageLookupByLibrary.simpleMessage(
      "เพิ่มการดำเนินการใหม่",
    ),
    "paths_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "เดิน หายใจ ทำสมาธิ หรือฝึกทักษะ 5 นาที? สิ่งเหล่านี้เป็นก้าวเล็กๆ ที่สำคัญได้ เพิ่มที่นี่เพื่อรักษาจังหวะของคุณไว้",
    ),
    "paths_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "ยังไม่มีการดำเนินการ",
    ),
    "paths_tab_status_update_failure_message":
        MessageLookupByLibrary.simpleMessage(
          "มีปัญหากับการอัปเดตการดำเนินการของคุณ",
        ),
    "paths_tab_status_update_restore_success_message":
        MessageLookupByLibrary.simpleMessage(
          "คุณได้กู้คืนการดำเนินการของคุณแล้ว",
        ),
    "paths_tab_status_update_success_message":
        MessageLookupByLibrary.simpleMessage("คุณดำเนินการเสร็จสมบูรณ์แล้ว"),
    "paths_tab_title": MessageLookupByLibrary.simpleMessage(
      "การดำเนินการล่าสุดของคุณ",
    ),
  };
}
