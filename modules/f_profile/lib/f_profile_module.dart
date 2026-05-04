import 'package:core/module/module_manifest.dart';
import 'package:f_profile/dependency_injection/dependency_injection.module.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class FProfileModule extends ModuleManifest {
  const FProfileModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FProfilePackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FProfileStrings.delegate;
}
