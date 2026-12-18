import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/app/routes/app_routes.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/app_theme_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/favorite_songs_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/language_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/notifications_settings_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/widgets/user_profile_card.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  final AppSettingsController settingsController;
  final MusicPlayerController musicController;
  final bool isRootTab;
  final int? unreadCount;
  final VoidCallback? onBellTap;
  final VoidCallback? onOpenMusicTab;

  const ProfileScreen({
    super.key,
    required this.settingsController,
    required this.musicController,
    this.isRootTab = false,
    this.unreadCount,
    this.onBellTap,
    this.onOpenMusicTab,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: settingsController,
      builder: (context, _) {
        return ListenableBuilder(
          listenable: musicController,
          builder: (context, _) {
            final favCount = musicController.favoriteTracks.length;
            final enabledNotifCount = _countEnabledNotifications();

            return Scaffold(
              appBar: isRootTab
                  ? CustomAppBar(
                      topSubtitle: t.userDetails,
                      title: t.profileTitle,
                      unreadCount: unreadCount,
                      onBellTap: onBellTap,
                    )
                  : CustomAppBar.simple(title: t.profileTitle),
              body: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg +
                      (isRootTab ? MediaQuery.paddingOf(context).bottom : 0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: t.userDetails,
                      actionText: t.editProfile,
                      onActionTap: () =>
                          showEditProfileDialog(context, settingsController),
                    ),
                    AppSpacing.h12,
                    UserProfileCard(settingsController: settingsController),
                    AppSpacing.h20,
                    AppText(t.moreSettings, style: AppTextStyles.headlineSm),
                    AppSpacing.h12,
                    AppCard(
                      padding: EdgeInsets.zero,
                      borderRadius: AppConstants.radiusLg,
                      child: Column(
                        children: [
                          ProfileMenuTile(
                            title: t.favoriteSongs,
                            valueText: '$favCount',
                            svgIcon: AppIcons.audioLines,
                            showDivider: true,
                            onTap: () => context.pushScreen(
                              FavoriteSongsScreen(
                                musicController: musicController,
                                onOpenMusicTab: onOpenMusicTab,
                              ),
                            ),
                          ),
                          ProfileMenuTile(
                            title: t.appearanceTheme,
                            valueText: _themeLabel(t),
                            icon: Icons.palette_outlined,
                            showDivider: true,
                            onTap: () => context.pushScreen(
                              AppThemeScreen(
                                settingsController: settingsController,
                              ),
                            ),
                          ),
                          ProfileMenuTile(
                            title: t.languageSection,
                            valueText: _languageLabel(),
                            icon: Icons.translate_rounded,
                            showDivider: true,
                            onTap: () => context.pushScreen(
                              LanguageScreen(
                                settingsController: settingsController,
                              ),
                            ),
                          ),
                          ProfileMenuTile(
                            title: t.notificationsSection,
                            valueText: '$enabledNotifCount/4',
                            svgIcon: AppIcons.bellRing,
                            showDivider: true,
                            onTap: () => context.pushScreen(
                              NotificationsSettingsScreen(
                                settingsController: settingsController,
                              ),
                            ),
                          ),
                          ProfileMenuTile(
                            title: t.replayOnboarding,
                            icon: Icons.restart_alt_rounded,
                            iconColor: scheme.error,
                            titleColor: scheme.error,
                            showArrow: false,
                            onTap: () {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                AppRoutes.onboarding,
                                (route) => false,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.h20,
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  int _countEnabledNotifications() {
    int count = 0;
    if (settingsController.priorityEmails) count++;
    if (settingsController.rideUpdates) count++;
    if (settingsController.weatherAlerts) count++;
    if (settingsController.musicDigest) count++;
    return count;
  }

  String _themeLabel(AppLocalizations t) {
    if (settingsController.themeMode == ThemeMode.light) return t.themeLight;
    if (settingsController.themeMode == ThemeMode.system) return t.themeSystem;
    return t.themeDark;
  }

  String _languageLabel() {
    final code = settingsController.locale.languageCode;
    if (code == 'hi') return 'हिन्दी';
    if (code == 'es') return 'Español';
    return 'English';
  }
}
