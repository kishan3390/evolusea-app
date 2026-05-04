import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/style/spacing.dart';
import 'package:flutter/material.dart';

extension BuildContextUtils on BuildContext {
  Spacing get spacing => Theme.of(this).extension<Spacing>()!;

  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  AppTypography get typography => Theme.of(this).extension<AppTypography>()!;

  DesignSystem get designSystem => Theme.of(this).extension<DesignSystem>()!;

  void showSnackBar({String? message}) => ScaffoldMessenger.of(this).showDorSnackBar(
    context: this,
    text: message ?? DesignSystemStrings.of(this).generic_error_snackbar_message,
    backgroundColor: colors.secondary.shade10,
    showCloseIcon: true,
  );

  Future<T?> showBottomSheet<T>({
    required Widget body,
    bool isDismissible = true,
    bool isScrollControlled = true,
    bool useRootNavigator = true,
  }) async {
    final T? result = await showModalBottomSheet<T>(
      context: this,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(this).size.height - MediaQueryData.fromView(View.of(this)).padding.top,
      ),
      builder: (_) => body,
      enableDrag: false,
      isDismissible: isDismissible,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
    );
    return result;
  }

  void hideKeyboard() {
    final FocusScopeNode currentFocus = FocusScope.of(this);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
