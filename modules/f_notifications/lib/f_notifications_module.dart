import 'package:core/module/module_manifest.dart';
import 'package:f_notifications/dependency_injection/dependency_injection.module.dart';
import 'package:f_notifications/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class FNotificationsModule extends ModuleManifest {
  const FNotificationsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FNotificationsPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FNotificationsStrings.delegate;
}
