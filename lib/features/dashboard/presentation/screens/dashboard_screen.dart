import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/utils/date_formatter.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/chat_screen.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/widgets/notification_tile.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/widgets/communication_card.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/widgets/music_card.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/widgets/transportation_card.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/widgets/weather_card.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class DashboardScreen extends StatefulWidget {
  final DashboardModel data;
  final List<EmailMessage>? emails;
  final String? userName;
  final MusicPlayerController musicController;
  final Set<int> enabledCards;
  final ValueChanged<int> onSwitchTab;
  final VoidCallback? onOpenActivity;
  final VoidCallback? onOpenWeather;

  const DashboardScreen({
    super.key,
    required this.data,
    this.emails,
    this.userName,
    required this.musicController,
    this.enabledCards = const {0, 1, 2, 3},
    required this.onSwitchTab,
    this.onOpenActivity,
    this.onOpenWeather,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DateTime _now;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _clockTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (!mounted) return;
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final data = widget.data;
    final activeEmails = widget.emails ?? data.emails;
    final unreadCount = activeEmails.where((e) => e.isUnread).length;
    final priorityCount = activeEmails.where((e) => e.isPriority).length;
    final displayName = widget.userName ?? data.userName;
    final showCommunication = widget.enabledCards.contains(0);
    final showTransport = widget.enabledCards.contains(1);
    final showWeather = widget.enabledCards.contains(2);
    final showMusic = widget.enabledCards.contains(3);

    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      appBar: CustomAppBar(
        topSubtitle: DateFormatter.formatHeaderDateTime(_now),
        title: DateFormatter.greetingForHour(_now.hour, displayName, t),
        hasUnread: unreadCount > 0,
        unreadCount: unreadCount,
        onBellTap: widget.onOpenActivity,
      ),
      body: ListenableBuilder(
        listenable: widget.musicController,
        builder: (context, _) {
          final showMiniPlayer =
              showMusic && widget.musicController.showMiniPlayer;

          return Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg + bottomInset + (showMiniPlayer ? 92 : 0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showTransport) ...[
                      TransportationCard(
                        ride: data.activeRide,
                        onTrackRide: () => widget.onSwitchTab(1),
                        onMessageDriver: () => context.pushScreen(
                          ChatScreen(
                            contactName: data.activeRide.driverName,
                            contactSubtitle:
                                '${data.activeRide.vehicleModel} • ${data.activeRide.plateNumber}',
                            contactPhone: data.activeRide.driverPhone,
                          ),
                        ),
                      ),
                      AppSpacing.h16,
                    ],
                    if (showWeather || showCommunication) ...[
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (showWeather)
                              Expanded(
                                child: WeatherCard(
                                  weather: data.weather,
                                  onTap: widget.onOpenWeather,
                                ),
                              ),
                            if (showWeather && showCommunication)
                              AppSpacing.w12,
                            if (showCommunication)
                              Expanded(
                                child: CommunicationCard(
                                  unreadCount: unreadCount,
                                  priorityCount: priorityCount,
                                  highlightText: data.inboxHighlight,
                                  onTap: widget.onOpenActivity,
                                ),
                              ),
                          ],
                        ),
                      ),
                      AppSpacing.h20,
                    ],
                    if (showCommunication) ...[
                      SectionHeader(
                        title: t.recentNotifications,
                        actionText: t.seeAll,
                        onActionTap: widget.onOpenActivity,
                      ),
                      AppSpacing.h12,
                      AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        child: Column(
                          children: List.generate(data.notifications.length, (
                            index,
                          ) {
                            return NotificationTile(
                              item: data.notifications[index],
                              showDivider:
                                  index < data.notifications.length - 1,
                              onTap: widget.onOpenActivity,
                            );
                          }),
                        ),
                      ),
                      AppSpacing.h16,
                    ],
                  ],
                ),
              ),
              if (showMiniPlayer)
                Positioned(
                  left: AppSpacing.lg,
                  right: AppSpacing.lg,
                  bottom: bottomInset,
                  child: MusicCard(
                    track: widget.musicController.currentTrack,
                    elapsedText: widget.musicController.elapsedText,
                    progress: widget.musicController.progress,
                    isPlaying: widget.musicController.isPlaying,
                    onTogglePlay: widget.musicController.togglePlay,
                    onPrevious: widget.musicController.previousTrack,
                    onNext: widget.musicController.nextTrack,
                    onClose: widget.musicController.dismissMiniPlayer,
                    onTap: () => widget.onSwitchTab(2),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
