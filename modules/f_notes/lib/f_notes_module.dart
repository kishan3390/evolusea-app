import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_notes/dependency_injection/dependency_injection.module.dart';
import 'package:f_notes/generated/l10n.dart';

class FNotesModule extends ModuleManifest {
  const FNotesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FNotesPackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    // TODO: Put your route guards here
  ];

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    // TODO: Put your navigation observers here
  ];

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FNotesStrings.delegate;
}
