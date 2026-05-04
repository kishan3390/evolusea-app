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
    "onboarding_page_back_button": MessageLookupByLibrary.simpleMessage(
      "ย้อนกลับ",
    ),
    "onboarding_page_compass_personality_subtitle":
        MessageLookupByLibrary.simpleMessage(
          "เลือกวิธีที่คุณต้องการให้เข็มทิศของคุณนำทางคุณ",
        ),
    "onboarding_page_compass_personality_title":
        MessageLookupByLibrary.simpleMessage("โทนเข็มทิศ"),
    "onboarding_page_fifth_step_description1": MessageLookupByLibrary.simpleMessage(
      "เราเข้าใจว่าความเชื่อมั่นคือรากฐานของการใช้ผลิตภัณฑ์ของเรา นั่นคือเหตุผลที่เราชี้แจงอย่างชัดเจนว่ามีการรวบรวมข้อมูลอะไรบ้าง ใช้อย่างไร และใครสามารถดูได้บ้าง",
    ),
    "onboarding_page_fifth_step_description2": MessageLookupByLibrary.simpleMessage(
      "ข้อมูลทั้งหมดของคุณได้รับการปกป้องด้วยมาตรฐานความเป็นส่วนตัวและความปลอดภัยสูงสุด คุณจึงรู้สึกมั่นใจและปลอดภัยขณะใช้งานแอป",
    ),
    "onboarding_page_fifth_step_title": MessageLookupByLibrary.simpleMessage(
      "ความปลอดภัยและสิทธิ์ส่วนบุคคลของคุณได้รับการปกป้องอยู่เสมอ",
    ),
    "onboarding_page_goal_subtitle": MessageLookupByLibrary.simpleMessage(
      "วันนี้คุณต้องการดูแลส่วนไหนของตัวเองเป็นพิเศษบ้าง?",
    ),
    "onboarding_page_goal_title": MessageLookupByLibrary.simpleMessage(
      "เป้าหมายของคุณ",
    ),
    "onboarding_page_profile_about_you_helper": m0,
    "onboarding_page_profile_about_you_hint": MessageLookupByLibrary.simpleMessage(
      "แชร์เฉพาะสิ่งที่รู้สึกสบายใจเท่านั้น - ซึ่งจะช่วยปรับขั้นตอนเล็กๆ ถัดไปของคุณให้เหมาะสม",
    ),
    "onboarding_page_profile_about_you_label":
        MessageLookupByLibrary.simpleMessage(
          "อะไรที่นำคุณมาที่นี่ในวันนี้? (ไม่บังคับ)",
        ),
    "onboarding_page_profile_belief_system_helper":
        MessageLookupByLibrary.simpleMessage(
          "เราจะต้องใช้รายละเอียดนี้เพื่อนำเสนอข้อมูลเกี่ยวกับกิจกรรมในปฏิทินที่เกี่ยวข้องกับเรื่องนี้ให้คุณ",
        ),
    "onboarding_page_profile_belief_system_hint":
        MessageLookupByLibrary.simpleMessage("เลือกความเชื่อของคุณ"),
    "onboarding_page_profile_belief_system_label":
        MessageLookupByLibrary.simpleMessage("ระบบความเชื่อ"),
    "onboarding_page_profile_button": MessageLookupByLibrary.simpleMessage(
      "ดำเนินการต่อ",
    ),
    "onboarding_page_profile_country_hint":
        MessageLookupByLibrary.simpleMessage("เลือกประเทศของคุณ"),
    "onboarding_page_profile_country_label":
        MessageLookupByLibrary.simpleMessage("ประเทศ"),
    "onboarding_page_profile_success_snackbar":
        MessageLookupByLibrary.simpleMessage("ตั้งค่าโปรไฟล์เสร็จสมบูรณ์แล้ว!"),
    "onboarding_page_profile_title": MessageLookupByLibrary.simpleMessage(
      "ตั้งค่าโปรไฟล์",
    ),
    "onboarding_page_profile_username_helper": m1,
    "onboarding_page_profile_username_hint":
        MessageLookupByLibrary.simpleMessage("ป้อนชื่อผู้ใช้ของคุณ"),
    "onboarding_page_profile_username_label":
        MessageLookupByLibrary.simpleMessage("ชื่อผู้ใช้"),
    "onboarding_page_sixth_step_description1": MessageLookupByLibrary.simpleMessage(
      "นับจากนี้เป็นต้นไป คุณจะมีคู่มือที่อ่อนโยนติดตัว ซึ่งเป็นเครื่องเตือนใจว่าความชัดเจน ความสมดุล และความสงบนั้นอยู่ใกล้แค่เอื้อมเสมอ",
    ),
    "onboarding_page_sixth_step_description2": MessageLookupByLibrary.simpleMessage(
      "หายใจเข้าลึกๆ ปล่อยใจให้สงบ และรู้ว่าพื้นที่นี้อยู่ตรงนี้เพื่อคุณ ไม่มีแรงกดดัน มีเพียงความเป็นไปได้เท่านั้น",
    ),
    "onboarding_page_sixth_step_description3": MessageLookupByLibrary.simpleMessage(
      "ไม่ว่าคุณจะกลับมาเพื่อหยุดพักชั่วครู่หรือใคร่ครวญอย่างลึกซึ้ง Evolusea จะพบคุณตามจังหวะของคุณเอง",
    ),
    "onboarding_page_sixth_step_description4": MessageLookupByLibrary.simpleMessage(
      "และไม่ต้องกังวล คุณสามารถแก้ไขรายละเอียดของคุณได้ทุกเมื่อในโปรไฟล์ของคุณ",
    ),
    "onboarding_page_sixth_step_title": MessageLookupByLibrary.simpleMessage(
      "คุณพร้อมที่จะเริ่มต้นแล้ว",
    ),
    "onboarding_page_third_step_description1":
        MessageLookupByLibrary.simpleMessage(
          "คู่มือที่สงบของคุณในแอปเพื่อช่วยคุณค้นหาทิศทาง",
        ),
    "onboarding_page_third_step_description2": MessageLookupByLibrary.simpleMessage(
      "ไม่ว่าคุณจะมองหาแรงบันดาลใจผ่านคำคมประจำวัน หยุดพักเพื่อใคร่ครวญด้วยการบันทึกในบันทึกส่วนตัว หรือต้องการความช่วยเหลือด้วยการถามคำถามเปิด - AI Compass อยู่ที่นี่เพื่อคุณ",
    ),
    "onboarding_page_third_step_description3": MessageLookupByLibrary.simpleMessage(
      "เราจับคู่เครื่องมือง่ายๆ เข้ากับคำแนะนำอย่างมีสติเพื่อให้คุณเติบโตได้ตามจังหวะและความเร็วของคุณเอง",
    ),
    "onboarding_page_third_step_title": MessageLookupByLibrary.simpleMessage(
      "พบกับเข็มทิศ AI ของคุณ",
    ),
  };
}
