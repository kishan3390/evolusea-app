import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';

extension ChatThemeContextExtensions on BuildContext {
  ChatTheme get chatTheme => ChatTheme(
    colors: ChatColors(
      primary: colors.secondary.shade100,
      onPrimary: colors.neutral.shade0,
      surface: colors.neutral.shade90,
      surfaceContainer: colors.secondary.shade90,
      surfaceContainerHigh: colors.secondary.shade90,
      surfaceContainerLow: colors.secondary.shade90,
      onSurface: colors.neutral.shade0,
    ),
    typography: ChatTypography(
      bodyLarge: typography.bodyLarge,
      bodyMedium: typography.bodyMedium,
      bodySmall: typography.bodySmall,
      labelLarge: typography.labelLarge,
      labelMedium: typography.bodyMedium,
      labelSmall: typography.labelSmall,
    ),
    shape: BorderRadius.all(
      Radius.circular(designSystem.radiusM),
    ),
  );
}
