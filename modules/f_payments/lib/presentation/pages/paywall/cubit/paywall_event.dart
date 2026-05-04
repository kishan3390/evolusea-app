import 'package:d_payments/utils/payment_errors.dart';
import 'package:equatable/equatable.dart';

sealed class PaywallPresentationEvent extends Equatable {
  const PaywallPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class PaywallSubscriptionPurchased extends PaywallPresentationEvent {
  const PaywallSubscriptionPurchased();
}

class PaywallError extends PaywallPresentationEvent {
  final PaymentError error;
  const PaywallError(this.error);
}

class PaywallSubscriptionRestored extends PaywallPresentationEvent {
  const PaywallSubscriptionRestored();
}

class PaywallSubscriptionRestoredNoSubscriptions extends PaywallPresentationEvent {
  const PaywallSubscriptionRestoredNoSubscriptions();
}

class PaywallSubscriptionPurchasedButNotSynced extends PaywallPresentationEvent {
  const PaywallSubscriptionPurchasedButNotSynced();
}

class PaywallSubscriptionRestoredButNotSynced extends PaywallPresentationEvent {
  const PaywallSubscriptionRestoredButNotSynced();
}
