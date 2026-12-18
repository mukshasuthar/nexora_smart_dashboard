import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  void hideKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void pushScreen(Widget screen) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    Navigator.of(this).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void showSnack(String message) {
    final scheme = Theme.of(this).colorScheme;
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: AppText(
            message,
            style: AppTextStyles.bodySm,
            color: scheme.onSurface,
          ),
          backgroundColor: scheme.surfaceContainerHigh,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: AppConstants.borderRadiusMd,
            side: BorderSide(color: scheme.outlineVariant),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }
}
