import 'package:equatable/equatable.dart';

sealed class PathPremiumBannerState extends Equatable {
  const PathPremiumBannerState();

  @override
  List<Object?> get props => <Object?>[];
}

class PathPremiumBannerStateIdle extends PathPremiumBannerState {
  const PathPremiumBannerStateIdle();
}

class PathPremiumBannerStateAccessGranted extends PathPremiumBannerState {
  const PathPremiumBannerStateAccessGranted();
}

class PathPremiumBannerStateAccessDenied extends PathPremiumBannerState {
  const PathPremiumBannerStateAccessDenied();
}
