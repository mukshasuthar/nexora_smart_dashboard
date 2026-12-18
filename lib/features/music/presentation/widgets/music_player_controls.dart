import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';

class MusicPlayerControls extends StatelessWidget {
  final double progress;
  final String elapsedText;
  final String durationText;
  final String? qualityLabel;
  final bool isPlaying;
  final bool isShuffleOn;
  final bool isRepeatOn;
  final ValueChanged<double>? onSeek;
  final VoidCallback? onTogglePlay;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onToggleShuffle;
  final VoidCallback? onToggleRepeat;

  const MusicPlayerControls({
    super.key,
    required this.progress,
    required this.elapsedText,
    required this.durationText,
    this.qualityLabel,
    required this.isPlaying,
    this.isShuffleOn = false,
    this.isRepeatOn = false,
    this.onSeek,
    this.onTogglePlay,
    this.onPrevious,
    this.onNext,
    this.onToggleShuffle,
    this.onToggleRepeat,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        AppProgressBar(
          value: progress,
          height: 4,
          activeColor: scheme.primaryContainer,
          onChanged: onSeek,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              elapsedText,
              style: AppTextStyles.monoSm,
              useTabularNums: true,
            ),
            if (qualityLabel != null && qualityLabel!.isNotEmpty)
              AppText(
                qualityLabel!,
                style: AppTextStyles.labelSm,
                color: scheme.secondary,
              ),
            AppText(
              durationText,
              style: AppTextStyles.monoSm,
              useTabularNums: true,
            ),
          ],
        ),
        AppSpacing.h20,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppButton.icon(
              svgIcon: AppIcons.shuffle,
              size: 40,
              iconSize: 18,
              backgroundColor: Colors.transparent,
              foregroundColor:
                  isShuffleOn ? scheme.primary : scheme.onSurfaceVariant,
              onPressed: onToggleShuffle,
            ),
            AppButton.icon(
              svgIcon: AppIcons.skipBack,
              size: 48,
              iconSize: 20,
              backgroundColor: scheme.surfaceContainerHigh,
              foregroundColor: scheme.onSurface,
              onPressed: onPrevious,
            ),
            AppButton.icon(
              key: const Key('music_play_pause_btn'),
              svgIcon: isPlaying ? AppIcons.pause : AppIcons.play,
              size: 64,
              iconSize: 24,
              backgroundColor: scheme.primaryContainer,
              foregroundColor: scheme.onPrimaryContainer,
              onPressed: onTogglePlay,
            ),
            AppButton.icon(
              svgIcon: AppIcons.skipForward,
              size: 48,
              iconSize: 20,
              backgroundColor: scheme.surfaceContainerHigh,
              foregroundColor: scheme.onSurface,
              onPressed: onNext,
            ),
            AppButton.icon(
              svgIcon: AppIcons.repeat,
              size: 40,
              iconSize: 18,
              backgroundColor: Colors.transparent,
              foregroundColor:
                  isRepeatOn ? scheme.secondary : scheme.onSurfaceVariant,
              onPressed: onToggleRepeat,
            ),
          ],
        ),
      ],
    );
  }
}
