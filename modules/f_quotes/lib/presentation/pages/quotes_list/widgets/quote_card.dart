import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_card.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class QuoteCard extends StatelessWidget {
  final DailyQuote quote;

  const QuoteCard({required this.quote});

  @override
  Widget build(BuildContext context) => DorCard.elevated(
    backgroundColor: context.colors.neutral.shade70,
    borderRadius: context.spacing.s,
    borderColor: context.colors.neutral.shade70,
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.m,
        vertical: context.spacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.xs,
        children: <Widget>[
          SvgPicture.asset(
            Assets.images.svg.icons.formatQuote,
            height: context.spacing.xl,
            width: context.spacing.xl,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
            colorFilter: ColorFilter.mode(
              context.colors.neutral.shade30,
              BlendMode.srcIn,
            ),
          ),
          Text(
            '"${quote.content}"',
            style: context.typography.titleMedium.colored(context.colors.secondary.shade0),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
