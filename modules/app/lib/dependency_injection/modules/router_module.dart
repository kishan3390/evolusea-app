import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/module/modules_config.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey();

@module
abstract class RouterModule {
  @singleton
  GoRouter getRouter(ModulesConfig modulesConfig) {
    final List<RouteGuard> guards = modulesConfig.routeGuards;
    late final GoRouter router;
    router = GoRouter(
      routes: modulesConfig.routes,
      navigatorKey: rootNavigatorKey,
      initialLocation: modulesConfig.defaultRoute.path,
      observers: modulesConfig.routeObservers,
      redirect: (BuildContext context, GoRouterState state) async {
        // If there's http or https scheme it means we're handling an applink - the in-app navigations don't have a scheme or a host
        if ((state.uri.scheme == 'http' || state.uri.scheme == 'https') && state.uri.fragment.isNotEmpty) {
          return state.uri.fragment;
        }
        if (state.matchedLocation == '/') {
          return modulesConfig.defaultRoute.path;
        }
        for (final RouteGuard guard in guards) {
          final RouteDefinition? redirect = await guard(state);
          if (redirect != null && state.topRoute?.name != redirect.name && state.name != redirect.name) {
            Fimber.i(
              'redirecting from ${state.name ?? state.topRoute?.name} to ${redirect.name} via ${guard.runtimeType}',
            );
            unawaited(Future<void>.microtask(() => router.goNamed(redirect.name)));
            return null;
          }
        }
        return null;
      },
      errorBuilder: (BuildContext context, GoRouterState state) {
        final GenericErrorHandler errorHandler = getIt<GenericErrorHandler>();
        return errorHandler.handleUnknownRouteError(context, state.error!, StackTrace.current);
      },
    );
    return router;
  }
}
