# NEXORA — Unified Service Dashboard

A clean, modern Flutter mobile application that brings everyday services—**Communication & Notifications**, **Transportation**, **Weather**, and **Music & Entertainment**—into a single, cohesive command center.

---

## Design Approach & Key Implementation Decisions

### 1. Information Hierarchy & Visual Prioritization
- **Time-sensitive updates first:** Live ride arrival (`Ride Arriving`, `On Time`, `4 min` ETA, route summary, `Track Ride`, and quick driver chat CTA) sits at the top of the Home Dashboard for immediate visibility, alongside a live clock and time-of-day greeting (`Good morning / afternoon / evening / night`).
- **Scannable 2-column summary:** Local Weather (`64° F • Cloudy`, `San Francisco`, `Wind Advisory` pill) and Inbox (`3` unread badge, `2 Priority`, latest subject) sit side-by-side in equal-height `IntrinsicHeight` cards.
- **Focused navigation & progressive disclosure:**
  - Floating bottom navigation bar (`AppBottomNavBar`, `extendBody: true`) covers 4 core destinations: **Home**, **Transport**, **Music**, and **Profile**.
  - Tapping the AppBar **Bell icon** (with live unread count badge), the **Inbox** card, or **See all** opens `CommunicationScreen` with synchronized unread counts across screens and in-app email preview + reply (`ChatScreen`).
  - Tapping the **Weather** card opens the detailed `WeatherScreen` (hourly & 7-day forecast + wind advisory).
  - Playing music from `MusicScreen` pins a floating, dismissible **Now Playing** mini-player (`MusicCard`) right above the bottom navigation bar on Home.

### 2. Visual System (Light-First with Dark & System Modes)
- **Dual-theme design system:** Defaults to a crisp Light Theme (`ThemeMode.light`) with full support for Dark Slate (`ThemeMode.dark`) and `ThemeMode.system` switching via `AppSettingsController`.
- **Semantic status tokens:** Cyber Teal (`#6BD8CB` / `#29A195`) for primary actions, Sky Cyan (`#93CCFF`) for weather/info, Emerald (`#4EDEA3`) for live/on-time states, and Amber (`#FFB95F`) for weather advisories, backed by theme-aware helpers in `AppColors`.
- **Tabular figures (`FontFeature.tabularFigures()`):** Applied to live clocks, ETAs, temperatures, unread badges, trip prices, and audio timestamps.

### 3. Reusable Component Architecture
19 reusable UI components live under `lib/core/widgets/` (exported via `widgets.dart`) and power every screen:
- **Primitives:** `AppText`, `AppIcon` (SVG + Material `IconData`), `AppImage`, `AppContainer`, `AppCard`, `AppAvatar`, `AppLoading`
- **Actions & Feedback:** `AppButton` (filled, outlined, disabled, icon-only), `AppTextButton`, `AppBadge` (status dot pills, numeric badges, filter chips), `AppProgressBar`, `AppPageIndicator`
- **Navigation & List Rows:** `CustomAppBar` (dashboard, onboarding, simple + optional `titleFontSize` and `unreadCount` badge), `AppHeader`, `AppBottomNavBar`, `SectionHeader`, `AppListTile`, `AppSelectTile`, `AppSwitchTile`

### 4. Interactive Features, Localization & Persistence
- **Real MP3 Playback & Favorites:** `MusicPlayerController` integrates `audioplayers` for local `.mp3` assets (`assets/music/`, mapped via `AppMusic`) with song-specific network cover art + gradient/icon fallback (`MusicArtworkBox`), queue playback, seek, shuffle, repeat, and a dedicated `FavoriteSongsScreen` that lists only liked tracks and jumps back to `MusicScreen` on tap.
- **Live Ride & In-App Chat:** `RideStatusCard` renders a custom route polyline map (`route_map.jpg`), opens the device dialer with the driver's number pre-filled via `url_launcher` (`PhoneHelper`), and opens `ChatScreen` with quick replies, outside-tap keyboard dismissal, and persistent keyboard focus on message send.
- **Localization (`gen-l10n`):** Full English (`en`), Hindi (`hi`), and Spanish (`es`) support via `lib/l10n/app_{en,hi,es}.arb`.
- **Local Persistence (`SharedPreferences`):** Theme mode, language, user profile details, notification switches, and favorite songs persist cleanly across app restarts.

### 5. Responsiveness & Extensibility
- **Responsive layout:** Built with `Expanded`, `Flexible`, `Wrap`, `SingleChildScrollView`, and safe scroll insets so every screen adapts cleanly from compact phones (`360×640`) to tablets (`834×1194`) and desktop/laptop widths (`1280×720`) without overflow.
- **Feature-first architecture:** Each service lives in `lib/features/<service>/` (`communication`, `transportation`, `weather`, `music`, `profile`, `onboarding`, `dashboard`), making it straightforward to add new service categories or swap `MockDashboardDatasource` for real APIs.

---

## Project Structure

```text
lib/
├── app/
│   ├── app.dart                  # Root MaterialApp, themes, l10n & route generation
│   ├── controllers/              # AppSettingsController (theme, locale, profile, prefs)
│   ├── routes/app_routes.dart    # Route names (/, /onboarding, /dashboard)
│   └── theme/                    # AppColors, AppTextStyles, AppTheme (light & dark)
├── core/
│   ├── constants/                # AppConstants, AppFonts, AppIcons, AppImages, AppMusic, AppSpacing, AppStrings
│   ├── extensions/               # ContextExtensions (SnackBar, navigation, keyboard)
│   ├── utils/                    # DateFormatter, PhoneHelper, ResponsiveHelper
│   └── widgets/                  # 19 reusable design-system widgets
├── data/
│   ├── datasources/              # MockDashboardDatasource
│   ├── models/                   # DashboardModel
│   └── repositories/             # DashboardRepository
├── l10n/                         # ARB translations (en, hi, es) & generated AppLocalizations
└── features/
    ├── onboarding/               # SplashScreen & 3-step card-customization OnboardingScreen
    ├── dashboard/                # MainShellScreen, DashboardScreen & summary/mini-player cards
    ├── communication/            # CommunicationScreen, ChatScreen, EmailSummary & NotificationTile
    ├── transportation/           # TransportationScreen & RideStatusCard
    ├── weather/                  # WeatherScreen & WeatherInfo
    ├── music/                    # MusicScreen, MusicPlayerController & MusicArtworkBox
    └── profile/                  # ProfileScreen, AppThemeScreen, LanguageScreen, NotificationsSettingsScreen & FavoriteSongsScreen
```

---

## Verification & Getting Started

```bash
flutter pub get
flutter gen-l10n
flutter analyze   # No issues found
flutter test      # 12/12 widget tests passing
flutter run
```
