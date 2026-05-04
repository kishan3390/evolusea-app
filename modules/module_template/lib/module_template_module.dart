import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:module_template/dependency_injection/dependency_injection.module.dart';
import 'package:module_template/generated/l10n.dart';

class ModuleTemplateModule extends ModuleManifest {
  const ModuleTemplateModule();

  @override
  MicroPackageModule get dependencyInjectionModule => ModuleTemplatePackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    // TODO: Put your route guards here
  ];

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    // TODO: Put your navigation observers here
  ];

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => ModuleTemplateStrings.delegate;
}
