import 'package:equatable/equatable.dart';
import 'package:version/version.dart';

class MaintenanceModeParams extends Equatable {
  final bool maintenanceActive;
  final Version reviewAppVersion;

  const MaintenanceModeParams({
    required this.maintenanceActive,
    required this.reviewAppVersion,
  });

  @override
  List<Object> get props => <Object>[
        maintenanceActive,
        reviewAppVersion,
      ];
}
