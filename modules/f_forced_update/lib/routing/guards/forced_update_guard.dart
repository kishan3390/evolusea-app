import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:f_forced_update/domain/use_case/get_min_app_version_use_case.dart';
import 'package:f_forced_update/routing/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:version/version.dart';

class ForcedUpdateGuard implements RouteGuard {
  const ForcedUpdateGuard();

  @override
  Future<RouteDefinition?> call(GoRouterState state) async {
    final AppInfoService appInfoService = getIt<AppInfoService>();
    final GetMinAppVersionUseCase getMinAppVersionUseCase = getIt<GetMinAppVersionUseCase>();
    final Version currentAppVersion = appInfoService.appVersion;
    final Version? minimalAppVersion = getMinAppVersionUseCase().fold(
      (GenericError failure) => null,
      (Version value) => value,
    );
    if (minimalAppVersion == null) {
      return null;
    }
    if (currentAppVersion >= minimalAppVersion) {
      return null;
    } else {
      return FForcedUpdateRoutes.forcedUpdate;
    }
  }
}
