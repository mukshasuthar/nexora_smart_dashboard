import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';
import 'package:nexora_smart_dashboard/data/repositories/dashboard_repository.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/communication_screen.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/screens/music_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/profile_screen.dart';
import 'package:nexora_smart_dashboard/features/transportation/presentation/screens/transportation_screen.dart';
import 'package:nexora_smart_dashboard/features/weather/presentation/screens/weather_screen.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainShellScreen extends StatefulWidget {
  final Set<int>? enabledCards;
  final AppSettingsController? settingsController;
  final SharedPreferences? prefs;

  const MainShellScreen({
    super.key,
    this.enabledCards,
    this.settingsController,
    this.prefs,
  });

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  final DashboardRepository _repository = DashboardRepository();
  late final DashboardModel _dashboardData;
  late List<EmailMessage> _emails;
  late final MusicPlayerController _musicController;
  late final AppSettingsController _settingsController;
  bool _ownsSettings = false;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _dashboardData = _repository.fetchDashboard();
    _emails = List<EmailMessage>.from(_dashboardData.emails);
    _musicController = MusicPlayerController(
      initialMusic: _dashboardData.music,
      prefs: widget.prefs,
    );
    if (widget.settingsController != null) {
      _settingsController = widget.settingsController!;
    } else {
      _settingsController = AppSettingsController(prefs: widget.prefs);
      _ownsSettings = true;
    }
  }

  @override
  void dispose() {
    _musicController.dispose();
    if (_ownsSettings) {
      _settingsController.dispose();
    }
    super.dispose();
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
  }

  void _openActivity() {
    context.pushScreen(
      CommunicationScreen(
        data: _dashboardData,
        emails: _emails,
        onEmailsUpdated: (updated) {
          setState(() => _emails = updated);
        },
      ),
    );
  }

  int get _unreadCount => _emails.where((e) => e.isUnread).length;

  void _openWeather() {
    context.pushScreen(
      WeatherScreen(
        weather: _dashboardData.weather,
        unreadCount: _unreadCount,
        onBellTap: _openActivity,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final activeCards = widget.enabledCards ?? const {0, 1, 2, 3};

    final screens = [
      ListenableBuilder(
        listenable: _settingsController,
        builder: (context, _) {
          return DashboardScreen(
            data: _dashboardData,
            emails: _emails,
            userName: _settingsController.userName,
            musicController: _musicController,
            enabledCards: activeCards,
            onSwitchTab: _onTabSelected,
            onOpenActivity: _openActivity,
            onOpenWeather: _openWeather,
          );
        },
      ),
      TransportationScreen(
        data: _dashboardData,
        unreadCount: _unreadCount,
        onBellTap: _openActivity,
      ),
      MusicScreen(
        controller: _musicController,
        unreadCount: _unreadCount,
        onBellTap: _openActivity,
      ),
      ProfileScreen(
        settingsController: _settingsController,
        musicController: _musicController,
        isRootTab: true,
        unreadCount: _unreadCount,
        onBellTap: _openActivity,
        onOpenMusicTab: () => _onTabSelected(2),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
        items: [
          AppNavItem(label: t.navHome, svgIcon: AppIcons.house),
          AppNavItem(label: t.navTransport, svgIcon: AppIcons.carFront),
          AppNavItem(label: t.navMusic, svgIcon: AppIcons.audioLines),
          AppNavItem(label: t.navProfile, icon: Icons.person_outline_rounded),
        ],
      ),
    );
  }
}
