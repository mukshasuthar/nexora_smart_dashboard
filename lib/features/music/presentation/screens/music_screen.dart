import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/widgets/music_artwork_box.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/widgets/music_player_controls.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class MusicScreen extends StatelessWidget {
  final MusicPlayerController controller;
  final int? unreadCount;
  final VoidCallback? onBellTap;

  const MusicScreen({
    super.key,
    required this.controller,
    this.unreadCount,
    this.onBellTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final activeTrack = controller.currentTrack;
        final upNext = controller.upNext;

        return Scaffold(
          appBar: CustomAppBar(
            topSubtitle: controller.stationLabel,
            title: t.musicTitle,
            unreadCount: unreadCount,
            onBellTap: onBellTap,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: MusicArtworkBox(
                        imageUrl: activeTrack.imageUrl,
                        iconSize: 72,
                        borderRadius: AppConstants.radiusXl,
                      ),
                    ),
                  ),
                ),
                AppSpacing.h20,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            activeTrack.title,
                            style: AppTextStyles.headlineMd,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          AppSpacing.h4,
                          AppText(
                            activeTrack.artist,
                            style: AppTextStyles.bodyMd,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.w12,
                    AppButton.icon(
                      icon: controller.isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 44,
                      backgroundColor: scheme.surfaceContainerHigh,
                      foregroundColor: controller.isFavorite
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      onPressed: controller.toggleFavorite,
                    ),
                  ],
                ),
                AppSpacing.h16,
                MusicPlayerControls(
                  progress: controller.progress,
                  elapsedText: controller.elapsedText,
                  durationText: controller.durationText,
                  isPlaying: controller.isPlaying,
                  isShuffleOn: controller.isShuffleOn,
                  isRepeatOn: controller.isRepeatOn,
                  onSeek: controller.seek,
                  onTogglePlay: controller.togglePlay,
                  onToggleShuffle: controller.toggleShuffle,
                  onToggleRepeat: controller.toggleRepeat,
                  onPrevious: controller.previousTrack,
                  onNext: controller.nextTrack,
                ),
                AppSpacing.h24,
                SectionHeader(title: t.upNextLabel),
                AppSpacing.h12,
                AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: Column(
                    children: List.generate(upNext.length, (index) {
                      final track = upNext[index];
                      return AppListTile(
                        leading: MusicArtworkBox(
                          imageUrl: track.imageUrl,
                          size: 44,
                          iconSize: 18,
                        ),
                        title: track.title,
                        subtitle: track.artist,
                        trailingText: track.duration,
                        showDivider: index < upNext.length - 1,
                        onTap: () => controller.playTrack(track),
                      );
                    }),
                  ),
                ),
                AppSpacing.h20,
              ],
            ),
          ),
        );
      },
    );
  }
}
