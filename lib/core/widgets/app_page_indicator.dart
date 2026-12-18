import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';

class AppPageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Color? activeColor;
  final Color? inactiveColor;

  const AppPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return Padding(
          padding: EdgeInsets.only(
            right: index == count - 1 ? 0 : AppSpacing.sm,
          ),
          child: AppContainer(
            width: isActive ? 24 : 6,
            height: 6,
            color: isActive
                ? (activeColor ?? scheme.primary)
                : (inactiveColor ?? scheme.surfaceContainerHighest),
            borderRadius: AppConstants.radiusFull,
            child: const SizedBox.shrink(),
          ),
        );
      }),
    );
  }
}
