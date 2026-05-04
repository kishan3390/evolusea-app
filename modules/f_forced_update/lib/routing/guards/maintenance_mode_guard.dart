import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:f_forced_update/domain/model/maintenance_mode_params.dart';
import 'package:f_forced_update/domain/use_case/get_maintenance_mode_params_use_case.dart';
import 'package:f_forced_update/routing/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:version/version.dart';

class MaintenanceModeGuard implements RouteGuard {
  const MaintenanceModeGuard();

  @override
  Future<RouteDefinition?> call(GoRouterState state) async {
    final AppInfoService appInfoService = getIt<AppInfoService>();
    final GetMaintenanceModeParamsUseCase getMaintenanceModeParamsUseCase = getIt<GetMaintenanceModeParamsUseCase>();
    final Version currentAppVersion = appInfoService.appVersion;
    final MaintenanceModeParams? maintenanceModeParams = getMaintenanceModeParamsUseCase().fold(
      (FirebaseError failure) => null,
      (MaintenanceModeParams value) => value,
    );
    if (maintenanceModeParams == null) {
      return null;
    }
    if (!maintenanceModeParams.maintenanceActive || currentAppVersion >= maintenanceModeParams.reviewAppVersion) {
      return null;
    } else if (state.name == FForcedUpdateRoutes.maintenanceMode.name) {
      return null;
    } else {
      return FForcedUpdateRoutes.maintenanceMode;
    }
  }
}
