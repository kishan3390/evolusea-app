import 'package:f_forced_update/domain/model/maintenance_mode_params.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:version/version.dart';

part 'maintenance_mode_params_dto.g.dart';

@JsonSerializable(createToJson: false)
class MaintenanceModeParamsDto {
  final bool maintenanceActive;
  final String reviewAppVersion;

  const MaintenanceModeParamsDto(this.maintenanceActive, this.reviewAppVersion);

  factory MaintenanceModeParamsDto.fromJson(Map<String, dynamic> json) => _$MaintenanceModeParamsDtoFromJson(json);
}

extension MaintenanceModeParamsDtoMapper on MaintenanceModeParamsDto {
  MaintenanceModeParams toDomain() {
    try {
      return MaintenanceModeParams(
        maintenanceActive: maintenanceActive,
        reviewAppVersion: Version.parse(reviewAppVersion),
      );
    } on FormatException catch (e) {
      Fimber.e('Error parsing reviewAppVersion: $reviewAppVersion to Version - ${e.message}');
      rethrow;
    }
  }
}
