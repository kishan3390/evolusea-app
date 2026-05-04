import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

abstract class ModulesConfig {
  final List<ModuleManifest> modules;

  ModulesConfig(this.modules);

  List<RouteGuard> get routeGuards => modules.expand((ModuleManifest manifest) => manifest.routeGuards).toList();

  List<NavigatorObserver> get routeObservers =>
      modules.expand((ModuleManifest manifest) => manifest.routeObservers).toList();

  List<LocalizationsDelegate<dynamic>> get localizationsDelegates =>
      modules.map((ModuleManifest module) => module.localizationsDelegate).nonNulls.toList();

  RouteDefinition get defaultRoute;

  List<RouteBase> get routes;
}
