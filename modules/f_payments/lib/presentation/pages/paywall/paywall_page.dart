import 'dart:io';

import 'package:d_payments/utils/payment_errors.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_payments/generated/l10n.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_cubit.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_event.dart';
import 'package:f_payments/presentation/pages/paywall/cubit/paywall_state.dart';
import 'package:f_payments/presentation/pages/paywall/widgets/paywall_content.dart';
import 'package:f_payments/presentation/pages/paywall/widgets/paywall_header.dart';
import 'package:f_payments/utils/payment_error_messages.dart';
import 'package:flutter/material.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';

class PaywallPage extends HookWidget {
  const PaywallPage({
    required this.sourceScreenName,
    super.key,
  });

  final String sourceScreenName;

  @override
  Widget build(BuildContext context) {
    final PaywallCubit paywallCubit = useBloc<PaywallCubit>();
    final PaywallState state = useBlocBuilder(paywallCubit);

    useOnce(
      () => paywallCubit.init(
        sourceScreenName: sourceScreenName,
      ),
    );

    useOnStreamChange(
      paywallCubit.presentation,
      onData: (PaywallPresentationEvent event) => _listener(paywallCubit, event, context),
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return DorScaffold(
      showAppBar: false,
      body: Column(
        children: <Widget>[
          Expanded(
            child: CustomScrollView(
              physics: const ClampingScrollPhysics(),
              slivers: <Widget>[
                const SliverToBoxAdapter(
                  child: PaywallHeader(),
                ),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.primary.shade50,
                    ),
                    child: DorRoundedContainer(
                      child: switch (state) {
                        PaywallStateLoading() => const Center(child: DorLoader()),
                        PaywallStateError() => DorErrorBox(
                          onRetryPressed: () => paywallCubit.init(
                            sourceScreenName: sourceScreenName,
                          ),
                        ),
                        PaywallStateLoaded(
                          products: final List<StoreProduct> products,
                          selectedProduct: final StoreProduct? selectedProduct,
                        ) =>
                          PaywallContent(
                            products: products,
                            selectedProduct: selectedProduct,
                            setSelectedProduct: paywallCubit.setSelectedProduct,
                          ),
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          switch (state) {
            PaywallStateLoaded(
              isGoPremiumLoading: final bool isGoPremiumLoading,
              isRestoreLoading: final bool isRestoreLoading,
            ) =>
              _GoPremiumSection(
                onPurchasePressed: () => paywallCubit.purchaseSubscription(),
                onRestorePressed: () => paywallCubit.restoreSubscription(),
                isGoPremiumLoading: isGoPremiumLoading,
                isRestoreLoading: isRestoreLoading,
              ),
            _ => const SizedBox.shrink(),
          },
        ],
      ),
    );
  }

  void _listener(PaywallCubit paywallCubit, PaywallPresentationEvent event, BuildContext context) {
    switch (event) {
      case PaywallSubscriptionPurchased():
        Navigator.of(context).pop();
        context.showSnackBar(message: FPaymentsStrings.current.paywall_page_subscription_purchased_message);
      case PaywallError(error: final PaymentError error):
        context.showSnackBar(message: error.message);
      case PaywallSubscriptionRestored():
        Navigator.of(context).pop();
        context.showSnackBar(message: FPaymentsStrings.current.paywall_page_subscription_restored_message);
      case PaywallSubscriptionRestoredNoSubscriptions():
        context.showSnackBar(
          message: FPaymentsStrings.current.paywall_page_subscription_restored_message_no_subscriptions,
        );
      case PaywallSubscriptionPurchasedButNotSynced():
        Navigator.of(context).pop();
        context.showSnackBar(
          message: FPaymentsStrings.current.paywall_page_subscription_purchased_message_but_not_synced,
        );
      case PaywallSubscriptionRestoredButNotSynced():
        Navigator.of(context).pop();
        context.showSnackBar(
          message: FPaymentsStrings.current.paywall_page_subscription_restored_message_but_not_synced,
        );
    }
  }
}

class _GoPremiumSection extends StatelessWidget {
  const _GoPremiumSection({
    required this.onPurchasePressed,
    required this.onRestorePressed,
    required this.isGoPremiumLoading,
    required this.isRestoreLoading,
  });

  final VoidCallback onPurchasePressed;
  final VoidCallback onRestorePressed;
  final bool isGoPremiumLoading;
  final bool isRestoreLoading;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(height: context.spacing.s),
        DorButton.filled(
          onPressed: onPurchasePressed,
          text: FPaymentsStrings.current.paywall_page_button_label,
          isLoading: isGoPremiumLoading,
          enabled: !isGoPremiumLoading && !isRestoreLoading,
        ),
        SizedBox(height: context.spacing.xs),
        DorButton.outlined(
          onPressed: onRestorePressed,
          text: FPaymentsStrings.current.paywall_page_restore_button_label,
          isLoading: isRestoreLoading,
          enabled: !isGoPremiumLoading && !isRestoreLoading,
        ),
        SizedBox(height: context.spacing.xs),
        Text(
          FPaymentsStrings.current.paywall_page_content_disclaimer(
            Platform.isAndroid ? FPaymentsStrings.current.google_play : FPaymentsStrings.current.app_store,
          ),
          style: context.typography.bodySmall.colored(context.colors.neutral.shade20),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: MediaQuery.paddingOf(context).bottom + context.spacing.xs),
      ],
    ),
  );
}
