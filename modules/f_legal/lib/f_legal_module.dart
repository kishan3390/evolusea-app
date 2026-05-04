import 'package:core/module/module_manifest.dart';
import 'package:f_legal/dependency_injection/dependency_injection.module.dart';
import 'package:f_legal/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class FLegalModule extends ModuleManifest {
  const FLegalModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FLegalPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FLegalStrings.delegate;
}
