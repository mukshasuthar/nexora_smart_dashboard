import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';

class AppProgressBar extends StatelessWidget {
  final double value;
  final double startFraction;
  final double height;
  final Color? activeColor;
  final Color? trackColor;
  final Gradient? gradient;
  final ValueChanged<double>? onChanged;

  const AppProgressBar({
    super.key,
    required this.value,
    this.startFraction = 0.0,
    this.height = 4,
    this.activeColor,
    this.trackColor,
    this.gradient,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final safeValue = value.clamp(0.0, 1.0);
    final safeStart = startFraction.clamp(0.0, safeValue);

    if (onChanged != null) {
      return SliderTheme(
        data: SliderTheme.of(context).copyWith(
          trackHeight: height,
          activeTrackColor: activeColor ?? scheme.primaryContainer,
          inactiveTrackColor: trackColor ?? scheme.surfaceContainerHigh,
          thumbColor: activeColor ?? scheme.primary,
          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
          overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
        ),
        child: Slider(
          value: safeValue,
          onChanged: onChanged,
        ),
      );
    }

    final startFlex = (safeStart * 100).round();
    final fillFlex = ((safeValue - safeStart) * 100).round();
    final endFlex = 100 - startFlex - fillFlex;

    return AppContainer(
      height: height,
      color: trackColor ?? scheme.surfaceContainerHigh,
      borderRadius: AppConstants.radiusFull,
      child: Row(
        children: [
          if (startFlex > 0) Spacer(flex: startFlex),
          if (fillFlex > 0)
            Expanded(
              flex: fillFlex,
              child: AppContainer(
                height: height,
                color: gradient == null
                    ? (activeColor ?? scheme.primaryContainer)
                    : null,
                gradient: gradient,
                borderRadius: AppConstants.radiusFull,
                child: const SizedBox.shrink(),
              ),
            ),
          if (endFlex > 0) Spacer(flex: endFlex),
        ],
      ),
    );
  }
}
