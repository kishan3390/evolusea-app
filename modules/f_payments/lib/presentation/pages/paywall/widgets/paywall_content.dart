import 'package:design_system/style/app_typography.dart';
import 'package:f_payments/generated/l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:f_payments/presentation/pages/paywall/widgets/subscription_selector_widget.dart';
import 'package:f_payments/utils/enums/premium_benefits.dart';
import 'package:flutter_svg/svg.dart';

class PaywallContent extends StatelessWidget {
  const PaywallContent({required this.products, required this.selectedProduct, required this.setSelectedProduct});

  final List<StoreProduct> products;
  final StoreProduct? selectedProduct;
  final void Function(StoreProduct?) setSelectedProduct;

  @override
  Widget build(BuildContext context) => Builder(
    builder: (BuildContext context) {
      //Hack to fit 2 elements per row in case
      //we need more subscriptions in the future
      //This allows to not edit the UI for each new subscription
      //Just add new product and the UI should work
      final double screenWidth = MediaQuery.of(context).size.width;
      final double containerPadding = context.spacing.sm * 2; // left + right padding
      final double spacing = context.spacing.xs;
      final double availableWidth = screenWidth - containerPadding;
      final double itemWidth = (availableWidth - spacing) / 2;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          RadioGroup<StoreProduct>(
            groupValue: selectedProduct,
            onChanged: (StoreProduct? value) => setSelectedProduct(value ?? selectedProduct),
            child: Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: <Widget>[
                for (final StoreProduct product in products)
                  SizedBox(
                    width: itemWidth,
                    child: SubscriptionSelectorWidget(
                      isSelected: selectedProduct == product,
                      onSelected: () => setSelectedProduct(product),
                      product: product,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: context.spacing.m),
          Text(
            FPaymentsStrings.current.paywall_page_content_title,
            style: context.typography.titleMedium.colored(context.colors.neutral.shade0),
          ),
          SizedBox(height: context.spacing.sm),
          const _PremiumBenefitsList(),
        ],
      );
    },
  );
}

class _PremiumBenefitsList extends StatelessWidget {
  const _PremiumBenefitsList();

  @override
  Widget build(BuildContext context) => Column(
    children: PremiumBenefits.values
        .asMap()
        .entries
        .expand((MapEntry<int, PremiumBenefits> entry) sync* {
          yield _PremiumBenefitsItem(benefit: entry.value);
          if (entry.key < PremiumBenefits.values.length - 1) {
            yield const DorDivider();
          }
        })
        .toList(growable: false),
  );
}

class _PremiumBenefitsItem extends StatelessWidget {
  const _PremiumBenefitsItem({required this.benefit});

  final PremiumBenefits benefit;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.s),
      child: Row(
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(context.spacing.s),
            decoration: BoxDecoration(
              color: context.colors.neutral.shade70,
              borderRadius: BorderRadius.circular(context.designSystem.radiusM),
            ),
            child: SvgPicture.asset(
              benefit.icon,
              width: context.spacing.ml,
              height: context.spacing.ml,
              fit: BoxFit.contain,
              colorFilter: ColorFilter.mode(
                context.colors.neutral.shade30,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: context.spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  benefit.title,
                  style: context.typography.labelLarge.colored(context.colors.neutral.shade0),
                ),
                Text(
                  benefit.description,
                  style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
