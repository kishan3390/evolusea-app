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
      "${itemsCount} ${Intl.plural(itemsCount, one: 'รายการ', other: 'รายการ')}";

  static String m1(itemsCount) =>
      "${itemsCount} ${Intl.plural(itemsCount, one: 'บอร์ด', other: 'บอร์ด')} สร้างแล้ว";

  static String m2(maxLength) =>
      "${Intl.plural(maxLength, one: 'สูงสุด ${maxLength} ตัวอักษร', other: 'สูงสุด ${maxLength} ตัวอักษร')}";

  static String m3(maxLength) =>
      "${Intl.plural(maxLength, one: 'สูงสุด ${maxLength} ตัวอักษร', other: 'สูงสุด ${maxLength} ตัวอักษร')}";

  static String m4(count) =>
      "${count} ${Intl.plural(count, one: 'โน้ต', other: 'โน้ต')}";

  static String m5(count) =>
      "${count} ${Intl.plural(count, one: 'เส้นทาง', other: 'เส้นทาง')}";

  static String m6(count) =>
      "${count} ${Intl.plural(count, one: 'เรื่อง', other: 'เรื่อง')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "boards_details_page_notes_section_title":
        MessageLookupByLibrary.simpleMessage("บันทึกที่รวมอยู่"),
    "boards_details_page_paths_section_title":
        MessageLookupByLibrary.simpleMessage("เส้นทางของคุณภายในบอร์ดนี้"),
    "boards_details_page_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage(
          "เรื่องราวภูมิปัญญาที่คุณบันทึกไว้",
        ),
    "boards_page_create_new_board_button_label":
        MessageLookupByLibrary.simpleMessage("สร้างบอร์ดใหม่"),
    "boards_page_empty_state_description": MessageLookupByLibrary.simpleMessage(
      "สร้างวิชวลบอร์ดใหม่และสร้างเรื่องราวที่ไม่เหมือนใครของคุณให้สมบูรณ์เมื่อเวลาผ่านไป",
    ),
    "boards_page_empty_state_title": MessageLookupByLibrary.simpleMessage(
      "ไม่มีบอร์ดในขณะนี้",
    ),
    "boards_page_list_item_items_count": m0,
    "boards_page_subtitle": m1,
    "boards_page_title": MessageLookupByLibrary.simpleMessage("วิชันบอร์ด"),
    "new_vision_board_form_description_field_helper": m2,
    "new_vision_board_form_description_field_hint":
        MessageLookupByLibrary.simpleMessage("อธิบายบอร์ดของคุณ"),
    "new_vision_board_form_description_field_label":
        MessageLookupByLibrary.simpleMessage("คำอธิบาย (ไม่บังคับ)"),
    "new_vision_board_form_notes_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("แก้ไขหมายเหตุ"),
    "new_vision_board_form_notes_section_button_label":
        MessageLookupByLibrary.simpleMessage("เลือกบันทึกย่อ"),
    "new_vision_board_form_notes_section_description":
        MessageLookupByLibrary.simpleMessage(
          "ใส่สิ่งที่อยู่ในใจคุณลงในบอร์ดของคุณเพื่อให้พื้นที่ของคุณมีความหมายมากขึ้น",
        ),
    "new_vision_board_form_notes_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("รวมหมายเหตุเพิ่มเติม"),
    "new_vision_board_form_notes_section_title":
        MessageLookupByLibrary.simpleMessage("หมายเหตุ"),
    "new_vision_board_form_paths_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("แก้ไขเส้นทาง"),
    "new_vision_board_form_paths_section_button_label":
        MessageLookupByLibrary.simpleMessage("เลือกเส้นทาง"),
    "new_vision_board_form_paths_section_description":
        MessageLookupByLibrary.simpleMessage(
          "เลือกเส้นทางที่โดนใจคุณและให้มันเป็นส่วนหนึ่งของการเดินทางของบอร์ดของคุณ",
        ),
    "new_vision_board_form_paths_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("รวมเส้นทางเพิ่มเติม"),
    "new_vision_board_form_paths_section_title":
        MessageLookupByLibrary.simpleMessage("เส้นทาง"),
    "new_vision_board_form_submit_button_label":
        MessageLookupByLibrary.simpleMessage("บันทึกบอร์ดใหม่"),
    "new_vision_board_form_title_field_helper": m3,
    "new_vision_board_form_title_field_hint":
        MessageLookupByLibrary.simpleMessage("ป้อนชื่อบอร์ดของคุณ"),
    "new_vision_board_form_title_field_label":
        MessageLookupByLibrary.simpleMessage("ชื่อ"),
    "new_vision_board_form_wisdom_stories_section_button_edit_label":
        MessageLookupByLibrary.simpleMessage("แก้ไขเรื่องราว"),
    "new_vision_board_form_wisdom_stories_section_button_label":
        MessageLookupByLibrary.simpleMessage("เลือกเรื่องราว"),
    "new_vision_board_form_wisdom_stories_section_description":
        MessageLookupByLibrary.simpleMessage(
          "ใส่สิ่งที่อยู่ในความคิดของคุณช่วงนี้ลงบนบอร์ดเพื่อให้พื้นที่ของคุณมีความหมายมากขึ้น",
        ),
    "new_vision_board_form_wisdom_stories_section_include_more_button":
        MessageLookupByLibrary.simpleMessage("รวมเรื่องราวเพิ่มเติม"),
    "new_vision_board_form_wisdom_stories_section_title":
        MessageLookupByLibrary.simpleMessage("เรื่องเล่าภูมิปัญญา"),
    "new_vision_board_page_about_section_title":
        MessageLookupByLibrary.simpleMessage("เกี่ยวกับ"),
    "new_vision_board_page_discard_changes_dialog_action_cancel":
        MessageLookupByLibrary.simpleMessage("แปลต่อ"),
    "new_vision_board_page_discard_changes_dialog_action_discard":
        MessageLookupByLibrary.simpleMessage("ใช่ ทิ้งไป"),
    "new_vision_board_page_discard_changes_dialog_message":
        MessageLookupByLibrary.simpleMessage(
          "ถ้าคุณทำตอนนี้ ข้อมูลที่คุณป้อนจะหายไป คุณสามารถแก้ไขต่อได้แทน",
        ),
    "new_vision_board_page_discard_changes_dialog_title":
        MessageLookupByLibrary.simpleMessage("ทิ้งบอร์ดนี้หรือไม่?"),
    "new_vision_board_page_failure_snackbar_message":
        MessageLookupByLibrary.simpleMessage("เกิดปัญหาในการเพิ่มบอร์ดของคุณ"),
    "new_vision_board_page_title": MessageLookupByLibrary.simpleMessage(
      "กระดานใหม่",
    ),
    "new_vision_board_page_trailing_icon_semantics_label":
        MessageLookupByLibrary.simpleMessage("ปิด"),
    "select_multiple_notes_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("ล้างทั้งหมด"),
    "select_multiple_notes_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("ยืนยัน"),
    "select_multiple_notes_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("คุณเลือก:"),
    "select_multiple_notes_bottom_sheet_selected_count_suffix": m4,
    "select_multiple_notes_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("เลือกโน้ต"),
    "select_multiple_paths_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("ล้างทั้งหมด"),
    "select_multiple_paths_bottom_sheet_close":
        MessageLookupByLibrary.simpleMessage("ปิด"),
    "select_multiple_paths_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("ยืนยัน"),
    "select_multiple_paths_bottom_sheet_future_paths":
        MessageLookupByLibrary.simpleMessage("เส้นทางในอนาคต"),
    "select_multiple_paths_bottom_sheet_past_paths":
        MessageLookupByLibrary.simpleMessage("เส้นทางในอดีต"),
    "select_multiple_paths_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("คุณได้เลือกแล้ว:"),
    "select_multiple_paths_bottom_sheet_selected_count_suffix": m5,
    "select_multiple_paths_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("เลือกเส้นทาง"),
    "select_multiple_paths_bottom_sheet_today_paths":
        MessageLookupByLibrary.simpleMessage("เส้นทางวันนี้"),
    "select_multiple_wisdom_stories_bottom_sheet_clear_all":
        MessageLookupByLibrary.simpleMessage("ล้างทั้งหมด"),
    "select_multiple_wisdom_stories_bottom_sheet_confirm":
        MessageLookupByLibrary.simpleMessage("ยืนยัน"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_prefix":
        MessageLookupByLibrary.simpleMessage("คุณได้เลือกแล้ว:"),
    "select_multiple_wisdom_stories_bottom_sheet_selected_count_suffix": m6,
    "select_multiple_wisdom_stories_bottom_sheet_title":
        MessageLookupByLibrary.simpleMessage("เลือกเรื่องราวภูมิปัญญา"),
    "vision_board_added_snackbar_message": MessageLookupByLibrary.simpleMessage(
      "เพิ่มบอร์ดสำเร็จแล้ว",
    ),
    "vision_board_delete_error_snackbar_message":
        MessageLookupByLibrary.simpleMessage("มีปัญหาในการลบวิชวลบอร์ดของคุณ"),
    "vision_board_details_page_edit_button_label":
        MessageLookupByLibrary.simpleMessage("แก้ไขบอร์ด"),
    "vision_board_notes_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("แก้ไขบันทึกย่อสำเร็จแล้ว"),
    "vision_board_paths_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage("แก้ไขเส้นทางเรียบร้อยแล้ว"),
    "vision_board_wisdom_stories_modified_snackbar_message":
        MessageLookupByLibrary.simpleMessage(
          "แก้ไขเรื่องราวภูมิปัญญาสำเร็จแล้ว",
        ),
  };
}
