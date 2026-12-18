import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/app/routes/app_routes.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_strings.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/screens/main_shell_screen.dart';
import 'package:nexora_smart_dashboard/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:nexora_smart_dashboard/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NexoraApp extends StatefulWidget {
  final SharedPreferences? prefs;

  const NexoraApp({super.key, this.prefs});

  @override
  State<NexoraApp> createState() => _NexoraAppState();
}

class _NexoraAppState extends State<NexoraApp> {
  late final AppSettingsController _settingsController;

  @override
  void initState() {
    super.initState();
    _settingsController = AppSettingsController(prefs: widget.prefs);
  }

  @override
  void dispose() {
    _settingsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _settingsController,
      builder: (context, _) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _settingsController.themeMode,
          locale: _settingsController.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: (settings) {
            if (settings.name == AppRoutes.dashboard) {
              final args = settings.arguments;
              final selectedCards = args is Set<int> ? args : null;
              return MaterialPageRoute(
                builder: (_) => MainShellScreen(
                  enabledCards: selectedCards,
                  settingsController: _settingsController,
                  prefs: widget.prefs,
                ),
              );
            }
            if (settings.name == AppRoutes.onboarding) {
              return MaterialPageRoute(
                builder: (_) => const OnboardingScreen(),
              );
            }
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          },
        );
      },
    );
  }
}
