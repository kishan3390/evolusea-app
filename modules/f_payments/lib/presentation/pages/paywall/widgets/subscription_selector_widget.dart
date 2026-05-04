import 'package:f_payments/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/models/store_product_wrapper.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:core/utils/extensions/string_extension.dart';

class SubscriptionSelectorWidget extends StatelessWidget {
  const SubscriptionSelectorWidget({
    required this.isSelected,
    required this.onSelected,
    required this.product,
  });

  final bool isSelected;
  final VoidCallback onSelected;
  final StoreProduct product;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.neutral.shade99,
    borderRadius: BorderRadius.circular(context.designSystem.radiusM),
    child: InkWell(
      onTap: onSelected,
      borderRadius: BorderRadius.circular(context.designSystem.radiusM),
      child: AnimatedContainer(
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.designSystem.radiusM),
          border: Border.all(
            color: isSelected ? context.colors.primary : context.colors.secondary.shade40,
            width: isSelected ? 2 : 0.5,
          ),
        ),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(context.spacing.s),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      product.subscriptionPeriod?.fromIso8601Duration ?? product.title,
                      style: context.typography.labelLarge.colored(
                        context.colors.neutral.shade0,
                      ),
                    ),
                    SizedBox(height: context.spacing.xs),
                    Text(
                      product.subscriptionPeriod != null
                          ? FPaymentsStrings.current.paywall_page_price_per_period(
                              product.priceString,
                              product.subscriptionPeriod?.toShortFormattedDuration ?? '',
                            )
                          : product.priceString,
                      style: context.typography.bodySmall.colored(
                        context.colors.neutral.shade20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DorRadio<StoreProduct>(value: product),
          ],
        ),
      ),
    ),
  );
}
