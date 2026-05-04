import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_wisdom_stories/dependency_injection/dependency_injection.module.dart';
import 'package:f_wisdom_stories/generated/l10n.dart';

class FWisdomStoriesModule extends ModuleManifest {
  const FWisdomStoriesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FWisdomStoriesPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FWisdomStoriesStrings.delegate;
}
