import 'package:core/routing/guards/route_guard.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

abstract class ModuleManifest {
  const ModuleManifest();

  MicroPackageModule get dependencyInjectionModule;

  List<RouteGuard> get routeGuards => <RouteGuard>[];

  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[];

  LocalizationsDelegate<dynamic>? get localizationsDelegate => null;

  List<Interceptor> get interceptors => <Interceptor>[];
}
