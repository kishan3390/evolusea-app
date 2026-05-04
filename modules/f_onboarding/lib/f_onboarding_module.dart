import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_onboarding/dependency_injection/dependency_injection.module.dart';
import 'package:f_onboarding/generated/l10n.dart';

class FOnboardingModule extends ModuleManifest {
  const FOnboardingModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FOnboardingPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FOnboardingStrings.delegate;
}
