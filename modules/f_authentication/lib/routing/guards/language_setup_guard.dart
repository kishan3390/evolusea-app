import 'dart:ui';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/app_language_service.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:go_router/go_router.dart';

class LanguageSetupGuard implements RouteGuard {
  const LanguageSetupGuard();

  @override
  Future<RouteDefinition?> call(GoRouterState state) async {
    final AppLanguageService languageService = getIt<AppLanguageService>();
    final Locale? savedLocale = await languageService.getLanguage();
    if (savedLocale == null) {
      return FAuthenticationRoutes.languageSelection;
    }
    return null;
  }
}
