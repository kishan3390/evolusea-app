import 'dart:ui';

import 'package:core/generated/l10n.dart';

enum AppLanguage {
  english,
  thai,
  indonesian;

  Locale get locale => switch (this) {
    AppLanguage.english => const Locale('en'),
    AppLanguage.thai => const Locale('th'),
    AppLanguage.indonesian => const Locale('id'),
  };

  String get name => switch (this) {
    AppLanguage.english => CoreStrings.current.generic_language_name_english,
    AppLanguage.thai => CoreStrings.current.generic_language_name_thai,
    AppLanguage.indonesian => CoreStrings.current.generic_language_name_indonesian,
  };

  String get analyticsParameterValue => switch (this) {
    AppLanguage.english => 'english',
    AppLanguage.thai => 'thai',
    AppLanguage.indonesian => 'indonesian',
  };
}
