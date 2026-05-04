import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class DorChatTheme extends StatelessWidget {
  final Widget child;

  const DorChatTheme({required this.child, super.key});

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: context.spacing.sm,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
          gapPadding: context.spacing.xxs,
          borderSide: BorderSide(
            color: context.colors.primary.shade50,
            width: 3,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
          gapPadding: context.spacing.xxs,
          borderSide: BorderSide(
            color: context.colors.primary.shade40,
            width: 0.5,
          ),
        ),
      ),
    ),
    child: child,
  );
}
