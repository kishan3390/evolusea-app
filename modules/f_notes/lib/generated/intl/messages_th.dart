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
    "new_note_form_description_field_helper": m0,
    "new_note_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage(
          "ใส่ข้อมูลบางอย่างเกี่ยวกับบันทึกใหม่ของคุณ",
        ),
    "new_note_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("คำอธิบาย (ไม่บังคับ)"),
    "new_note_form_mood_field_hint": MessageLookupByLibrary.simpleMessage(
      "เลือกอารมณ์ของคุณในวันนี้",
    ),
    "new_note_form_mood_field_label": MessageLookupByLibrary.simpleMessage(
      "อารมณ์",
    ),
    "new_note_form_submit_button_label": MessageLookupByLibrary.simpleMessage(
      "บันทึกโน้ตใหม่",
    ),
    "new_note_form_title_field_helper": m1,
    "new_note_form_title_field_hint": MessageLookupByLibrary.simpleMessage(
      "ป้อนชื่อบันทึกของคุณ",
    ),
    "new_note_form_title_field_label": MessageLookupByLibrary.simpleMessage(
      "หัวข้อ",
    ),
    "new_note_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("เพิ่มต่อไป"),
    "new_note_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ยกเลิก"),
    "new_note_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "ถ้าทำตอนนี้ ข้อมูลที่ป้อนจะหายไป คุณสามารถแก้ไขต่อแทนได้",
        ),
    "new_note_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("ทิ้งบันทึกนี้ใช่ไหม?"),
    "new_note_page_discard_edit_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("แก้ไขต่อ"),
    "new_note_page_discard_edit_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ออก"),
    "new_note_page_discard_edit_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "หากคุณทำเช่นนั้น การแก้ไขของคุณจะหายไป คุณสามารถเลือกแก้ไขต่อแทนได้",
        ),
    "new_note_page_discard_edit_dialog_title":
        MessageLookupByLibrary.simpleMessage("ออกโดยไม่บันทึกใช่หรือไม่"),
    "new_note_page_edit_button_label": MessageLookupByLibrary.simpleMessage(
      "อัปเดตโน้ต",
    ),
    "new_note_page_edit_title": MessageLookupByLibrary.simpleMessage(
      "แก้ไขโน้ต",
    ),
    "new_note_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage("มีปัญหาในการเพิ่มโน้ตของคุณ"),
    "new_note_page_title": MessageLookupByLibrary.simpleMessage("เพิ่มบันทึก"),
    "new_note_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("ปิด"),
    "note_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "เพิ่มบันทึกสำเร็จแล้ว",
    ),
    "note_delete_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "ลบโน้ตเรียบร้อยแล้ว",
    ),
    "note_details_page_delete_note_button_semantics_label":
        MessageLookupByLibrary.simpleMessage("ลบโน้ต"),
    "note_details_page_delete_note_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("ยกเลิก"),
    "note_details_page_delete_note_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ลบออก"),
    "note_details_page_delete_note_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "เมื่อนำออกแล้ว จะไม่แสดงในสมุดบันทึกของคุณและคุณไม่สามารถยกเลิกการกระทำนี้ได้",
        ),
    "note_details_page_delete_note_dialog_title":
        MessageLookupByLibrary.simpleMessage("ลบบันทึกนี้หรือไม่"),
    "note_details_page_edit_note_button_label":
        MessageLookupByLibrary.simpleMessage("แก้ไขโน้ต"),
    "note_updated_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "บันทึกได้รับการอัปเดตเรียบร้อยแล้ว",
    ),
    "notes_tab_add_new_note_button_label": MessageLookupByLibrary.simpleMessage(
      "เพิ่มบันทึกใหม่",
    ),
    "notes_tab_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "แบ่งปันสิ่งที่สำคัญสำหรับคุณในตอนนี้ เราจะบันทึกไว้ในบันทึกของคุณและย้อนกลับมาดูด้วยกันได้ทุกเมื่อ",
    ),
    "notes_tab_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "ยังไม่มีบันทึกย่อ",
    ),
    "notes_tab_title": MessageLookupByLibrary.simpleMessage(
      "บันทึกย่อล่าสุดของคุณ",
    ),
  };
}
