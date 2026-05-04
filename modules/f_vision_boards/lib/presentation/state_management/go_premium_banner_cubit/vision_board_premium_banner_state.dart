import 'package:equatable/equatable.dart';

sealed class VisionBoardPremiumBannerState extends Equatable {
  const VisionBoardPremiumBannerState();

  @override
  List<Object?> get props => <Object?>[];
}

class VisionBoardPremiumBannerStateIdle extends VisionBoardPremiumBannerState {
  const VisionBoardPremiumBannerStateIdle();
}

class VisionBoardPremiumBannerStateAccessGranted extends VisionBoardPremiumBannerState {
  const VisionBoardPremiumBannerStateAccessGranted();
}

class VisionBoardPremiumBannerStateAccessDenied extends VisionBoardPremiumBannerState {
  const VisionBoardPremiumBannerStateAccessDenied();
}
