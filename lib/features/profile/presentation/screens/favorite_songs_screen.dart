import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/widgets/music_artwork_box.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class FavoriteSongsScreen extends StatefulWidget {
  final MusicPlayerController musicController;
  final VoidCallback? onOpenMusicTab;

  const FavoriteSongsScreen({
    super.key,
    required this.musicController,
    this.onOpenMusicTab,
  });

  @override
  State<FavoriteSongsScreen> createState() => _FavoriteSongsScreenState();
}

class _FavoriteSongsScreenState extends State<FavoriteSongsScreen> {
  late Set<String> _draftFavorites;

  @override
  void initState() {
    super.initState();
    _draftFavorites = widget.musicController.favoriteTracks
        .map((track) => track.title)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final favoriteTracks = widget.musicController.favoriteTracks;

    return Scaffold(
      appBar: CustomAppBar.simple(title: t.favoriteSongs),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              Expanded(
                child: favoriteTracks.isEmpty
                    ? Center(
                        child: AppCard(
                          width: double.infinity,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(
                                icon: Icons.favorite_border_rounded,
                                size: 32,
                                color: scheme.onSurfaceVariant,
                              ),
                              AppSpacing.h12,
                              AppText(
                                t.noFavoriteSongs,
                                style: AppTextStyles.bodyMd,
                                color: scheme.onSurfaceVariant,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        child: AppCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: Column(
                            children: List.generate(favoriteTracks.length, (
                              index,
                            ) {
                              final track = favoriteTracks[index];
                              final isFav = _draftFavorites.contains(
                                track.title,
                              );

                              return AppListTile(
                                title: track.title,
                                subtitle: '${track.artist} • ${track.duration}',
                                leading: MusicArtworkBox(
                                  imageUrl: track.imageUrl,
                                  size: 44,
                                  iconSize: 18,
                                ),
                                showDivider: index < favoriteTracks.length - 1,
                                trailing: AppButton.icon(
                                  icon: isFav
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 36,
                                  iconSize: 18,
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: isFav
                                      ? scheme.primary
                                      : scheme.onSurfaceVariant,
                                  onPressed: () {
                                    setState(() {
                                      if (isFav) {
                                        _draftFavorites.remove(track.title);
                                      } else {
                                        _draftFavorites.add(track.title);
                                      }
                                    });
                                  },
                                ),
                                onTap: () {
                                  widget.musicController.playTrack(track);
                                  if (widget.onOpenMusicTab != null) {
                                    Navigator.pop(context);
                                    widget.onOpenMusicTab!();
                                  } else {
                                    context.showSnack(
                                      t.nowPlayingTrack(track.title),
                                    );
                                  }
                                },
                              );
                            }),
                          ),
                        ),
                      ),
              ),
              if (favoriteTracks.isNotEmpty) ...[
                AppSpacing.h16,
                AppButton(
                  text: t.saveChanges,
                  width: double.infinity,
                  onPressed: () {
                    widget.musicController.setFavoriteTitles(_draftFavorites);
                    Navigator.pop(context);
                    context.showSnack(t.changesSaved);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
