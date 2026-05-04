import 'package:equatable/equatable.dart';

sealed class NotePremiumBannerState extends Equatable {
  const NotePremiumBannerState();

  @override
  List<Object?> get props => <Object?>[];
}

class NotePremiumBannerStateIdle extends NotePremiumBannerState {
  const NotePremiumBannerStateIdle();
}

class NotePremiumBannerStateAccessGranted extends NotePremiumBannerState {
  const NotePremiumBannerStateAccessGranted();
}

class NotePremiumBannerStateAccessDenied extends NotePremiumBannerState {
  const NotePremiumBannerStateAccessDenied();
}
