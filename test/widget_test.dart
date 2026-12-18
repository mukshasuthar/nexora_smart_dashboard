import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexora_smart_dashboard/app/app.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/utils/date_formatter.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_bottom_nav_bar.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_card.dart';
import 'package:nexora_smart_dashboard/data/repositories/dashboard_repository.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/chat_screen.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/communication_screen.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/screens/main_shell_screen.dart';
import 'package:nexora_smart_dashboard/features/dashboard/presentation/widgets/music_card.dart';
import 'package:nexora_smart_dashboard/features/music/presentation/controllers/music_player_controller.dart';
import 'package:nexora_smart_dashboard/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/app_theme_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/favorite_songs_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/language_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/notifications_settings_screen.dart';
import 'package:nexora_smart_dashboard/features/profile/presentation/screens/profile_screen.dart';
import 'package:nexora_smart_dashboard/features/weather/presentation/screens/weather_screen.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('NexoraApp opens splash and transitions to onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NexoraApp());

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to NEXORA'), findsOneWidget);

    // Verify NexoraApp defaults to Light theme and wires both themes
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.brightness, Brightness.light);
    expect(app.darkTheme?.brightness, Brightness.dark);
    expect(app.themeMode, ThemeMode.light);
  });

  testWidgets('OnboardingScreen renders cleanly on compact 360x640 phone', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OnboardingScreen(),
      ),
    );

    expect(find.text('Welcome to NEXORA'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Pick Your Daily Cards'), findsOneWidget);
  });

  testWidgets('MainShellScreen shows 4 tabs and opens Activity and Weather', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const MainShellScreen(),
      ),
    );

    final now = DateTime.now();
    final tEn = AppLocalizations.of(
      tester.element(find.byType(DashboardScreen)),
    );
    expect(
      find.text(DateFormatter.greetingForHour(now.hour, 'Alex', tEn)),
      findsOneWidget,
    );
    expect(
      find.text('•  ${DateFormatter.formatHeaderDateTime(now)}'),
      findsOneWidget,
    );
    // Verify time-of-day greeting transitions
    expect(DateFormatter.greetingForHour(9, 'Alex', tEn), 'Good morning, Alex');
    expect(
      DateFormatter.greetingForHour(14, 'Alex', tEn),
      'Good afternoon, Alex',
    );
    expect(
      DateFormatter.greetingForHour(19, 'Alex', tEn),
      'Good evening, Alex',
    );
    expect(DateFormatter.greetingForHour(23, 'Alex', tEn), 'Good night, Alex');
    // Mini-player should be hidden initially before user plays music
    expect(find.byType(MusicCard), findsNothing);
    expect(
      tester.getTopLeft(find.byType(AppBottomNavBar)).dy,
      greaterThan(400),
    );
    expect(
      tester.getSize(find.byType(DashboardScreen)).height,
      greaterThan(400),
    );
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Transport'), findsOneWidget);
    expect(find.text('Music'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    // Activity and Weather are no longer bottom nav tabs
    expect(find.text('Activity'), findsNothing);

    // Tap Bell icon in AppBar (showing count 3) -> opens CommunicationScreen
    expect(find.text('2 Priority'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('appbar_bell_badge')).first,
        matching: find.text('3'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('appbar_bell_btn')).first);
    await tester.pumpAndSettle();
    expect(find.text('Communication'), findsOneWidget);
    expect(find.textContaining('3 unread • 2 priority'), findsOneWidget);
    expect(find.text('Unread (3)'), findsOneWidget);

    // Reading an unread email updates count to 2 both here and back on Dashboard
    await tester.tap(find.text('Elena Rostova'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Unread (2)'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const Key('appbar_bell_badge')).first,
        matching: find.text('2'),
      ),
      findsOneWidget,
    );

    // Tap Weather card on Home -> opens WeatherScreen
    await tester.tap(find.text('San Francisco'));
    await tester.pumpAndSettle();
    expect(find.text('Hourly Forecast'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    final launchedUrls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          (call) async {
            if (call.method == 'launch') {
              final args = call.arguments as Map<dynamic, dynamic>;
              launchedUrls.add(args['url'] as String);
              return true;
            }
            return true;
          },
        );
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/url_launcher'),
            null,
          );
    });

    await tester.tap(find.text('Transport'));
    await tester.pump();
    expect(find.text('Transportation'), findsOneWidget);
    await tester.tap(find.byKey(const Key('ride_call_btn')));
    await tester.pump();
    expect(launchedUrls, ['tel:+14155550192']);

    await tester.tap(find.text('Profile'));
    await tester.pump();
    expect(find.text('Profile'), findsNWidgets(2));

    await tester.tap(find.text('Music'));
    await tester.pump();
    expect(find.text('UP NEXT'), findsOneWidget);
    expect(find.text('Ace Mashup'), findsOneWidget);
    expect(find.text('MP3 Audio'), findsNothing);

    // Music does not auto-play until user taps Play
    expect(find.text('0:00'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('0:00'), findsOneWidget);

    // Tap Play button -> timer advances -> shows mini-player on Home above bottom bar
    await tester.tap(find.byKey(const Key('music_play_pause_btn')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('0:02'), findsOneWidget);

    // Pause, resume, and switch Next/Previous cleanly without exceptions
    await tester.tap(find.byKey(const Key('music_play_pause_btn')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('music_play_pause_btn')));
    await tester.pump();

    // Tap "Ace Mashup" in UP NEXT and check it appears pinned on Home
    await tester.tap(find.text('Ace Mashup'));
    await tester.pump();
    await tester.tap(find.text('Home'));
    await tester.pump();
    expect(find.byType(MusicCard), findsOneWidget);
    expect(find.text('Ace Mashup'), findsOneWidget);
    expect(
      tester.getBottomLeft(find.byType(MusicCard)).dy,
      lessThanOrEqualTo(tester.getTopLeft(find.byType(AppBottomNavBar)).dy),
    );

    // Tap Close icon on mini-player to dismiss it
    await tester.tap(find.byKey(const Key('mini_player_close_btn')));
    await tester.pump();
    expect(find.byType(MusicCard), findsNothing);
  });

  testWidgets(
    'ProfileScreen manages theme, language (gen-l10n), and favorites',
    (WidgetTester tester) async {
      final settings = AppSettingsController();
      final data = DashboardRepository().fetchDashboard();
      final music = MusicPlayerController(initialMusic: data.music);

      await tester.pumpWidget(
        ListenableBuilder(
          listenable: settings,
          builder: (context, _) {
            return MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: settings.themeMode,
              locale: settings.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: ProfileScreen(
                settingsController: settings,
                musicController: music,
              ),
            );
          },
        ),
      );

      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Alex Mercer'), findsOneWidget);
      expect(find.text('More Settings'), findsOneWidget);
      expect(find.text('Favorite Songs'), findsOneWidget);
      expect(find.text('App Theme'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('Notifications'), findsOneWidget);

      // Open App Theme screen, select Light, and save
      await tester.tap(find.text('App Theme'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Light'));
      await tester.pump();
      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();
      expect(settings.themeMode, ThemeMode.light);

      // Open Language screen, select Hindi, and save
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('हिन्दी'));
      await tester.pump();
      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();
      expect(settings.locale.languageCode, 'hi');
      expect(find.text('प्रोफ़ाइल और सेटिंग्स'), findsOneWidget);
      expect(find.text('अन्य सेटिंग्स'), findsOneWidget);

      // Open Favorite Songs screen -> initially empty until user likes a song
      await tester.tap(find.text('पसंदीदा गाने'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'अभी कोई पसंदीदा गाना नहीं है। जोड़ने के लिए दिल आइकन दबाएं।',
        ),
        findsOneWidget,
      );
      expect(find.text('12 Bore'), findsNothing);
      expect(find.text('Ace Mashup'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      music.dispose();
      settings.dispose();
    },
  );

  testWidgets(
    'MainShellScreen renders cleanly in Light Theme across all tabs',
    (WidgetTester tester) async {
      final settings = AppSettingsController()..setThemeMode(ThemeMode.light);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings.themeMode,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MainShellScreen(settingsController: settings),
        ),
      );

      expect(find.textContaining('Alex'), findsOneWidget);
      await tester.tap(find.text('San Francisco'));
      await tester.pumpAndSettle();
      expect(find.text('Hourly Forecast'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Inbox'));
      await tester.pumpAndSettle();
      expect(find.text('Communication'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Transport'));
      await tester.pump();
      expect(find.text('Transportation'), findsOneWidget);

      await tester.tap(find.text('Music'));
      await tester.pump();
      expect(find.text('UP NEXT'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pump();
      expect(find.text('Profile'), findsNWidgets(2));

      await tester.pumpWidget(const SizedBox.shrink());
      settings.dispose();
    },
  );

  testWidgets('All main screens localize to Hindi when locale is hi', (
    WidgetTester tester,
  ) async {
    final settings = AppSettingsController()..setLocale(const Locale('hi'));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        locale: settings.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MainShellScreen(settingsController: settings),
      ),
    );

    final tHi = AppLocalizations.of(
      tester.element(find.byType(DashboardScreen)),
    );
    expect(
      find.text(
        DateFormatter.greetingForHour(DateTime.now().hour, 'Alex', tHi),
      ),
      findsOneWidget,
    );
    expect(find.text('होम'), findsOneWidget);
    expect(find.text('राइड ट्रैक करें'), findsOneWidget);
    expect(find.text('हाल की सूचनाएं'), findsOneWidget);

    await tester.tap(find.text('इनबॉक्स'));
    await tester.pumpAndSettle();
    expect(find.text('संचार'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('यात्रा'));
    await tester.pump();
    expect(find.text('परिवहन'), findsOneWidget);

    await tester.tap(find.text('होम'));
    await tester.pump();
    await tester.tap(find.text('मौसम'));
    await tester.pumpAndSettle();
    expect(find.text('प्रति घंटा पूर्वानुमान'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('संगीत'));
    await tester.pump();
    expect(find.text('अगला'), findsOneWidget);

    await tester.tap(find.text('प्रोफ़ाइल'));
    await tester.pump();
    expect(find.text('प्रोफ़ाइल और सेटिंग्स'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('ChatScreen sends quick reply and shows auto reply', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ChatScreen(
          contactName: 'Marcus Vance',
          contactSubtitle: 'Polestar 2 • 8XLR402',
        ),
      ),
    );

    expect(find.text('Marcus Vance'), findsOneWidget);
    expect(find.text('Online'), findsOneWidget);
    expect(find.byKey(const Key('chat_call_btn')), findsOneWidget);

    // Verify Chat call button invokes url_launcher with tel: number
    final launchedUrls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          (call) async {
            if (call.method == 'launch') {
              final args = call.arguments as Map<dynamic, dynamic>;
              launchedUrls.add(args['url'] as String);
              return true;
            }
            return true;
          },
        );
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/url_launcher'),
            null,
          );
    });

    await tester.tap(find.byKey(const Key('chat_call_btn')));
    await tester.pump();
    expect(launchedUrls, ['tel:+14155550192']);

    // Focus TextField, type + Send keeps keyboard open, tap outside hides it
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'On my way');
    await tester.tap(find.byKey(const Key('chat_send_btn')));
    await tester.pump();
    expect(find.text('On my way'), findsOneWidget);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );

    await tester.tap(find.text('Marcus Vance'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isFalse,
    );

    await tester.tap(find.text("I'm at the pickup point"));
    await tester.pump();
    expect(find.text("I'm at the pickup point"), findsNWidgets(2));

    await tester.pump(const Duration(milliseconds: 700));
    expect(
      find.text('Got it! Pulling up outside 450 Mission St shortly.'),
      findsOneWidget,
    );
  });

  testWidgets('OnboardingScreen adapts cleanly for iPad and laptop sizes', (
    WidgetTester tester,
  ) async {
    // iPad Portrait
    tester.view.physicalSize = const Size(834, 1194);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OnboardingScreen(),
      ),
    );
    expect(find.text('Welcome to NEXORA'), findsOneWidget);

    // Laptop Landscape
    tester.view.physicalSize = const Size(1280, 720);
    await tester.pumpAndSettle();
    expect(find.text('Welcome to NEXORA'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Pick Your Daily Cards'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Ready When You Are'), findsOneWidget);
  });

  testWidgets('DashboardScreen fills full width on phone, iPad, and laptop', (
    WidgetTester tester,
  ) async {
    // Compact Phone
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const MainShellScreen(),
      ),
    );
    expect(tester.getSize(find.byType(DashboardScreen)).width, 360.0);
    expect(find.text('Track Ride'), findsOneWidget);

    // iPad Portrait
    tester.view.physicalSize = const Size(834, 1194);
    await tester.pump();
    expect(tester.getSize(find.byType(DashboardScreen)).width, 834.0);
    expect(tester.getSize(find.byType(AppBottomNavBar)).width, 834.0);

    // Laptop Landscape
    tester.view.physicalSize = const Size(1280, 720);
    await tester.pump();
    expect(tester.getSize(find.byType(DashboardScreen)).width, 1280.0);
    expect(tester.getSize(find.byType(AppBottomNavBar)).width, 1280.0);
  });

  testWidgets(
    'Weather, Communication, Chat, and Profile fill full width on all sizes',
    (WidgetTester tester) async {
      final data = DashboardRepository().fetchDashboard();
      final settings = AppSettingsController();
      final music = MusicPlayerController(initialMusic: data.music);
      addTearDown(() {
        settings.dispose();
        music.dispose();
      });

      Widget wrap(Widget child) {
        return MaterialApp(
          theme: AppTheme.darkTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: child,
        );
      }

      final sizes = [
        const Size(360, 640),
        const Size(834, 1194),
        const Size(1280, 720),
      ];

      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      for (final size in sizes) {
        tester.view.physicalSize = size;

        await tester.pumpWidget(wrap(WeatherScreen(weather: data.weather)));
        expect(
          tester.getSize(find.byType(SingleChildScrollView)).width,
          size.width,
        );

        await tester.pumpWidget(wrap(CommunicationScreen(data: data)));
        expect(
          tester.getSize(find.byType(SingleChildScrollView)).width,
          size.width,
        );

        await tester.pumpWidget(
          wrap(
            const ChatScreen(
              contactName: 'Marcus Vance',
              contactSubtitle: 'Polestar 2 • 8XLR402',
            ),
          ),
        );
        expect(tester.getSize(find.byType(ChatScreen)).width, size.width);

        await tester.pumpWidget(
          wrap(
            ProfileScreen(
              settingsController: settings,
              musicController: music,
            ),
          ),
        );
        expect(
          tester.getSize(find.byType(SingleChildScrollView)).width,
          size.width,
        );

        await tester.pumpWidget(
          wrap(NotificationsSettingsScreen(settingsController: settings)),
        );
        expect(
          tester.getSize(find.byType(SingleChildScrollView)).width,
          size.width - 32.0,
        );

        await tester.pumpWidget(
          wrap(AppThemeScreen(settingsController: settings)),
        );
        expect(tester.getSize(find.byType(ListView)).width, size.width - 32.0);

        await tester.pumpWidget(
          wrap(FavoriteSongsScreen(musicController: music)),
        );
        expect(
          tester.getSize(find.byType(AppCard).first).width,
          size.width - 32.0,
        );

        await tester.pumpWidget(
          wrap(LanguageScreen(settingsController: settings)),
        );
        expect(tester.getSize(find.byType(ListView)).width, size.width - 32.0);
      }
    },
  );

  testWidgets(
    'Persists theme, language, notifications, and favorite songs across restarts',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final data = DashboardRepository().fetchDashboard();

      // Session 1: verify Light default, then change theme, language, notifs, favorites
      final settings1 = AppSettingsController(prefs: prefs);
      final music1 = MusicPlayerController(
        initialMusic: data.music,
        prefs: prefs,
      );
      expect(settings1.themeMode, ThemeMode.light);
      expect(music1.favoriteTracks, isEmpty);

      // Update theme, language, notifications, and favorite songs
      settings1.setThemeMode(ThemeMode.dark);
      settings1.setLocale(const Locale('hi'));
      settings1.setPriorityEmails(false);
      settings1.setMusicDigest(true);
      music1.toggleTrackFavorite(data.music.upNext.first);
      await tester.pump();

      settings1.dispose();
      music1.dispose();

      // Session 2 (simulated app restart with same SharedPreferences)
      final settings2 = AppSettingsController(prefs: prefs);
      final music2 = MusicPlayerController(
        initialMusic: data.music,
        prefs: prefs,
      );
      expect(settings2.themeMode, ThemeMode.dark);
      expect(settings2.locale.languageCode, 'hi');
      expect(settings2.priorityEmails, isFalse);
      expect(settings2.musicDigest, isTrue);
      expect(music2.favoriteTracks.map((e) => e.title), ['Ace Mashup']);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings2.themeMode,
          locale: settings2.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: FavoriteSongsScreen(musicController: music2),
        ),
      );

      // Only liked songs appear; unliked songs remain hidden
      expect(find.text('Ace Mashup'), findsOneWidget);
      expect(find.text('12 Bore'), findsNothing);
      expect(find.text('FUNKY'), findsNothing);

      // Unlike and save -> empty state appears and persists
      await tester.tap(find.byIcon(Icons.favorite_rounded).first);
      await tester.pump();
      await tester.tap(find.text('सहेजें'));
      await tester.pumpAndSettle();
      expect(music2.favoriteTracks, isEmpty);

      // Session 3 -> empty favorites also persist
      final music3 = MusicPlayerController(
        initialMusic: data.music,
        prefs: prefs,
      );
      expect(music3.favoriteTracks, isEmpty);

      music3.dispose();
      music2.dispose();
      settings2.dispose();
    },
  );

  testWidgets('AppSwitchTile toggles custom rotated slim switch and saves', (
    WidgetTester tester,
  ) async {
    final settings = AppSettingsController();
    addTearDown(settings.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: NotificationsSettingsScreen(settingsController: settings),
      ),
    );

    expect(settings.rideUpdates, isTrue);
    await tester.tap(find.byType(AnimatedContainer).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();
    expect(settings.rideUpdates, isFalse);
  });
}
