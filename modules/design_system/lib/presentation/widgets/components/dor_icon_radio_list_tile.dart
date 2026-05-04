import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DorRadioIconListTile<T> extends StatelessWidget {
  const DorRadioIconListTile({
    required this.value,
    required this.onTap,
    required this.icon,
    required this.title,
    this.isAlternativeVersion = false,
    super.key,
  });

  final T value;
  final String icon;
  final String title;
  final VoidCallback onTap;
  final bool isAlternativeVersion;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        border: Border.all(
          color: context.colors.secondary.shade40,
          width: 0.5,
        ),
        color: isAlternativeVersion ? context.colors.secondary.shade40 : context.colors.neutral.shade99,
      ),
      child: Material(
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        color: context.colors.neutral.shade99,
        child: InkWell(
          onTap: onTap,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    color: isAlternativeVersion ? context.colors.secondary.shade90 : context.colors.tertiary.shade95,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(context.designSystem.radiusM),
                      bottomLeft: Radius.circular(context.designSystem.radiusM),
                    ),
                  ),
                  padding: EdgeInsets.all(context.spacing.s),
                  child: SvgPicture.asset(
                    icon,
                    height: 32,
                    width: 32,
                    fit: BoxFit.contain,
                    colorFilter: ColorFilter.mode(
                      isAlternativeVersion ? context.colors.secondary.shade50 : context.colors.tertiary.shade50,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              Container(
                width: 0.5,
                color: context.colors.secondary.shade40,
              ),
              SizedBox(width: context.spacing.s),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: context.spacing.s),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      style: context.typography.labelLarge.colored(context.colors.neutral.shade0),
                    ),
                  ),
                ),
              ),
              SizedBox(width: context.spacing.s),
              DorRadio<T>(value: value),
              SizedBox(width: context.spacing.xxs),
            ],
            ),
          ),
        ),
      ),
    ),
  );
}
