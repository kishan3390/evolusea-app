import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:f_authentication/dependency_injection/dependency_injection.module.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/routing/guards/account_setup_guard.dart';
import 'package:f_authentication/routing/guards/language_setup_guard.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class FAuthenticationModule extends ModuleManifest {
  const FAuthenticationModule({
    required this.onboardingRoute,
    this.maintenanceModeRoute,
    this.forcedUpdateRoute,
  });

  final RouteDefinition onboardingRoute;
  final RouteDefinition? maintenanceModeRoute;
  final RouteDefinition? forcedUpdateRoute;

  @override
  MicroPackageModule get dependencyInjectionModule => FAuthenticationPackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    const LanguageSetupGuard(),
    AccountSetupGuard(
      onboardingRoute: onboardingRoute,
      maintenanceModeRoute: maintenanceModeRoute,
      forcedUpdateRoute: forcedUpdateRoute,
    ),
  ];

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FAuthenticationStrings.delegate;
}
