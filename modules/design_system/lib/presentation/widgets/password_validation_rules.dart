import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PasswordValidationRules<B extends BlocBase<S>, S> extends StatelessWidget {
  final BlocWidgetSelector<S, PasswordField> selector;

  const PasswordValidationRules({required this.selector, super.key});

  @override
  Widget build(BuildContext context) => BlocSelector<B, S, PasswordField>(
    selector: selector,
    builder: (BuildContext context, PasswordField field) {
      final ValidationError? validationError = field.error;
      final List<PasswordRequirementMatcher> failedPasswordMatchers = validationError != null
          ? validationError is PasswordIsTooWeak
                ? validationError.failedMatchers
                : field.matchers
          : <PasswordRequirementMatcher>[];

      Color computeRuleColor(PasswordRequirementMatcher matcherToCheck) {
        if (field.isPure) {
          return context.colors.neutral.shade20;
        } else if (failedPasswordMatchers.contains(matcherToCheck)) {
          return context.colors.error.shade60;
        }
        return context.colors.success.shade60;
      }

      Color computeRuleIconColor(PasswordRequirementMatcher matcherToCheck) {
        if (field.isPure) {
          return context.colors.neutral.shade0.withValues(alpha: 0.16);
        } else if (failedPasswordMatchers.contains(matcherToCheck)) {
          return context.colors.error.shade60;
        }
        return context.colors.success.shade60;
      }

      String computeRuleIcon(PasswordRequirementMatcher matcherToCheck) {
        if (field.isPure) {
          return Assets.images.svg.icons.circleFilled;
        } else if (failedPasswordMatchers.contains(matcherToCheck)) {
          return Assets.images.svg.icons.close;
        }
        return Assets.images.svg.icons.check;
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.spacing.xxs,
        children: <Widget>[
          _PasswordValidationRule(
            text: DesignSystemStrings.of(context).password_validation_rule_min_8_characters,
            icon: computeRuleIcon(const Min8CharactersMatcher()),
            color: computeRuleColor(const Min8CharactersMatcher()),
            iconColor: computeRuleIconColor(const Min8CharactersMatcher()),
          ),
          _PasswordValidationRule(
            text: DesignSystemStrings.of(context).password_validation_rule_min_1_special_character,
            icon: computeRuleIcon(const SpecialCharactersMatcher()),
            color: computeRuleColor(const SpecialCharactersMatcher()),
            iconColor: computeRuleIconColor(const SpecialCharactersMatcher()),
          ),
          _PasswordValidationRule(
            text: DesignSystemStrings.of(context).password_validation_rule_min_1_uppercase_letter,
            icon: computeRuleIcon(const UppercaseLetterMatcher()),
            color: computeRuleColor(const UppercaseLetterMatcher()),
            iconColor: computeRuleIconColor(const UppercaseLetterMatcher()),
          ),
          _PasswordValidationRule(
            text: DesignSystemStrings.of(context).password_validation_rule_min_1_lowercase_letter,
            icon: computeRuleIcon(const LowercaseLetterMatcher()),
            color: computeRuleColor(const LowercaseLetterMatcher()),
            iconColor: computeRuleIconColor(const LowercaseLetterMatcher()),
          ),
          _PasswordValidationRule(
            text: DesignSystemStrings.of(context).password_validation_rule_min_1_number,
            icon: computeRuleIcon(const NumberMatcher()),
            color: computeRuleColor(const NumberMatcher()),
            iconColor: computeRuleIconColor(const NumberMatcher()),
          ),
        ],
      );
    },
  );
}

class _PasswordValidationRule extends StatelessWidget {
  final String text;
  final Color color;
  final String icon;
  final Color iconColor;

  const _PasswordValidationRule({required this.text, required this.color, required this.icon, required this.iconColor});

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Padding(
        padding: EdgeInsets.symmetric(horizontal: context.spacing.xxs),
        child: SvgPicture.asset(
          icon,
          width: context.spacing.sm,
          height: context.spacing.sm,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        ),
      ),
      SizedBox(width: context.spacing.xxs),
      Text(text, style: context.typography.bodySmall.copyWith(color: color)),
    ],
  );
}
