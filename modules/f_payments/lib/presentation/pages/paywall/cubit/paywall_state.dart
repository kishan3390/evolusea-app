import 'package:equatable/equatable.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';

sealed class PaywallState extends Equatable {
  const PaywallState();

  @override
  List<Object?> get props => <Object?>[];
}

class PaywallStateLoading extends PaywallState {
  const PaywallStateLoading();
}

class PaywallStateError extends PaywallState {
  const PaywallStateError();
}

class PaywallStateLoaded extends PaywallState {
  final bool isGoPremiumLoading;
  final bool isRestoreLoading;
  final List<StoreProduct> products;
  final StoreProduct? selectedProduct;

  const PaywallStateLoaded({required this.products, required this.selectedProduct, required this.isGoPremiumLoading, required this.isRestoreLoading});

  @override
  List<Object?> get props => <Object?>[products, selectedProduct, isGoPremiumLoading, isRestoreLoading];
}
