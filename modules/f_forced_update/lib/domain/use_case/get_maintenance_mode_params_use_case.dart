import 'dart:convert';

import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:f_forced_update/data/model/maintenance_mode_params_dto.dart';
import 'package:f_forced_update/domain/model/maintenance_mode_params.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMaintenanceModeParamsUseCase {
  static const String _maintenanceModeKey = 'maintenance_mode';

  final RemoteConfigService _remoteConfigService;

  GetMaintenanceModeParamsUseCase(this._remoteConfigService);

  Either<FirebaseError, MaintenanceModeParams> call() =>
      _remoteConfigService.getString(_maintenanceModeKey).map((String jsonString) {
        final Map<String, dynamic> json = jsonDecode(jsonString) as Map<String, dynamic>;
        final MaintenanceModeParamsDto dto = MaintenanceModeParamsDto.fromJson(json);
        return dto.toDomain();
      });
}
