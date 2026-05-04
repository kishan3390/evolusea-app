import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:f_forced_update/dependency_injection/dependency_injection.module.dart';
import 'package:f_forced_update/generated/l10n.dart';
import 'package:f_forced_update/routing/guards/forced_update_guard.dart';
import 'package:f_forced_update/routing/guards/maintenance_mode_guard.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class FForcedUpdateModule extends ModuleManifest {
  const FForcedUpdateModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FForcedUpdatePackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    const ForcedUpdateGuard(),
    const MaintenanceModeGuard(),
  ];

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FForcedUpdateStrings.delegate;
}
