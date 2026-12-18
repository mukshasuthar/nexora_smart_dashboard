import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/music/data/music_model.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/widgets/music_artwork_box.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class MusicCard extends StatelessWidget {
  final TrackItem track;
  final String elapsedText;
  final double progress;
  final bool isPlaying;
  final VoidCallback? onTogglePlay;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onClose;
  final VoidCallback? onTap;

  const MusicCard({
    super.key,
    required this.track,
    required this.elapsedText,
    required this.progress,
    this.isPlaying = false,
    this.onTogglePlay,
    this.onPrevious,
    this.onNext,
    this.onClose,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final statusColor = isPlaying
        ? AppColors.successFg(context)
        : scheme.onSurfaceVariant;

    return AppCard(
      padding: AppSpacing.cardPaddingSm,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              MusicArtworkBox(
                imageUrl: track.imageUrl,
                size: 44,
                iconSize: 18,
              ),
              AppSpacing.w8,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppContainer(
                          width: 6,
                          height: 6,
                          color: statusColor,
                          isCircle: true,
                          child: const SizedBox.shrink(),
                        ),
                        AppSpacing.w4,
                        AppText(
                          isPlaying ? t.nowPlaying : t.paused,
                          style: AppTextStyles.labelSm,
                          color: statusColor,
                        ),
                      ],
                    ),
                    AppText(
                      track.title,
                      style: AppTextStyles.titleSm,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppText(
                      track.artist,
                      style: AppTextStyles.bodySm,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              AppButton.icon(
                svgIcon: AppIcons.skipBack,
                size: 30,
                iconSize: 15,
                backgroundColor: Colors.transparent,
                foregroundColor: scheme.onSurfaceVariant,
                onPressed: onPrevious,
              ),
              AppSpacing.w4,
              AppButton.icon(
                svgIcon: isPlaying ? AppIcons.pause : AppIcons.play,
                size: 36,
                iconSize: 16,
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                onPressed: onTogglePlay,
              ),
              AppSpacing.w4,
              AppButton.icon(
                svgIcon: AppIcons.skipForward,
                size: 30,
                iconSize: 15,
                backgroundColor: Colors.transparent,
                foregroundColor: scheme.onSurfaceVariant,
                onPressed: onNext,
              ),
              if (onClose != null) ...[
                AppSpacing.w4,
                AppButton.icon(
                  key: const Key('mini_player_close_btn'),
                  icon: Icons.close_rounded,
                  size: 28,
                  iconSize: 16,
                  backgroundColor: scheme.surfaceContainerHigh,
                  foregroundColor: scheme.onSurfaceVariant,
                  onPressed: onClose,
                ),
              ],
            ],
          ),
          AppSpacing.h8,
          Row(
            children: [
              Expanded(
                child: AppProgressBar(
                  value: progress,
                  activeColor: scheme.secondary,
                ),
              ),
              AppSpacing.w12,
              AppText(
                '$elapsedText / ${track.duration}',
                style: AppTextStyles.monoSm,
                useTabularNums: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
