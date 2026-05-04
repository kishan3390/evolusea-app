import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/routing/utils/analytics_route_arguments.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

String? _defaultNameExtractor(RouteSettings settings) => settings.name;

bool _defaultRouteFilter(Route<dynamic>? route) => route is PageRoute;

class RouterAnalyticsObserver extends NavigatorObserver {
  RouterAnalyticsObserver({
    this.nameExtractor = _defaultNameExtractor,
    this.routeFilter = _defaultRouteFilter,
    void Function(PlatformException error)? onError,
  }) : _onError = onError;

  final ScreenNameExtractor nameExtractor;
  final RouteFilter routeFilter;
  final void Function(PlatformException error)? _onError;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (routeFilter(route)) {
      _sendScreenView(route);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null && routeFilter(newRoute)) {
      _sendScreenView(newRoute);
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null && routeFilter(previousRoute) && routeFilter(route)) {
      _sendScreenView(previousRoute);
    }
  }

  void _sendScreenView(Route<dynamic> route) {
    final String? screenName = route.settings.name;
    final AnalyticsRouteArguments? analyticsArguments =
        route.settings.arguments != null && route.settings.arguments is Map<String, dynamic>
        ? AnalyticsRouteArguments.fromJson(route.settings.arguments! as Map<String, dynamic>)
        : null;

    if (screenName != null) {
      final AnalyticsService analyticsService = getIt<AnalyticsService>();
      analyticsService
          .logScreenViewEvent(
            screenName: screenName,
            className: analyticsArguments?.className,
            eventName: analyticsArguments?.eventName,
            eventActivity: analyticsArguments?.activityName,
          )
          .catchError(
            (dynamic e) =>
                _onError == null ? debugPrint('$FirebaseAnalyticsObserver: $e') : _onError(e as PlatformException),
            test: (Object e) => e is PlatformException,
          );
    }
  }
}
