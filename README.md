# NEXORA — Unified Smart Dashboard

A dark-first, high-contrast Flutter mobile dashboard that brings everyday services—**Transportation**, **Weather**, **Communication & Notifications**, and **Music**—into a single calm, scannable command center.

---

## Design Approach & Key Implementation Decisions

### 1. Information Hierarchy & Visual Prioritization
- **Time-sensitive updates first:** Live ride status (`Ride Arriving`, `On Time`, `4 min` ETA, route strip, and `Track Ride` CTA) sits at the top of the Home Dashboard so urgent transit info is visible immediately without scrolling.
- **Scannable 2-column summary:** Weather (`64°`, `San Francisco`, `Wind Advisory` badge) and Inbox (`7` unread, `3 Priority`, latest subject) sit side-by-side in equal-height cards for quick morning triage.
- **Progressive disclosure:** Home shows concise summaries and top 3 notifications, while tapping any card, `See all`, `Track Ride`, or the floating bottom navigation bar opens the dedicated service view (`Activity`, `Transport`, `Weather`, `Music`).

### 2. Visual System (Dark Slate Minimalism)
- **Tonal surface layering** (`#0A0F14` -> `#0F1419` -> `#1B2025` -> `#252A30` -> `#30353B`) creates depth and card separation without heavy borders or visual clutter.
- **Semantic status accents:** Cyber Teal (`#6BD8CB` / `#29A195`) for primary actions, Sky Cyan (`#93CCFF`) for weather/info, Emerald (`#4EDEA3`) for live/on-time states, and Amber (`#FFB95F`) for weather advisories.
- **Tabular numbers (`FontFeature.tabularFigures()`):** Applied to clocks, ETAs, temperatures, prices, and playback timestamps so numbers align cleanly.

### 3. Reusable Component Architecture
Shared UI primitives live in `lib/core/widgets/` and are reused across all 9 screens (Splash, Onboarding 1–3, Home, Communication, Transportation, Weather, Music):
- `AppText`, `AppIcon` (supports both SVG assets and Material `IconData`), `AppImage`, `AppContainer`, `AppCard`
- `AppButton` (filled, outlined, disabled, icon-only), `AppTextButton`, `AppBadge` (status dot pills, numeric badges, filter chips)
- `AppListTile` (notifications, activity timeline, rides, music queue, onboarding cards), `SectionHeader`, `CustomAppBar`, `AppBottomNavBar`, `AppProgressBar`, `AppPageIndicator`, `AppLoading`

### 4. Responsiveness & Extensibility
- **Responsive layout:** Scroll-safe onboarding pages for compact phones (`360×640`+) and `ResponsiveHelper.constrain` (max width `560dp`) for wider/tablet screens.
- **Feature-first structure:** Each service lives under `lib/features/<service>/` with its own data model and widgets, fed through `DashboardModel` and `DashboardRepository` so adding new service categories (e.g., Calendar or Smart Home) requires minimal changes.

---

## Project Structure

```text
lib/
├── app/
│   ├── app.dart                  # Root MaterialApp & route generation
│   ├── routes/app_routes.dart    # Route names (/, /onboarding, /dashboard)
│   └── theme/                    # AppColors, AppTextStyles, AppTheme
├── core/
│   ├── constants/                # AppConstants, AppFonts, AppIcons, AppImages, AppSpacing, AppStrings
│   ├── extensions/               # ContextExtensions (SnackBar, screen width)
│   ├── utils/                    # DateFormatter, ResponsiveHelper
│   └── widgets/                  # 16 reusable design-system widgets
├── data/
│   ├── datasources/              # MockDashboardDatasource
│   ├── models/                   # DashboardModel
│   └── repositories/             # DashboardRepository
└── features/
    ├── onboarding/               # SplashScreen & 3-step OnboardingScreen
    ├── dashboard/                # MainShellScreen, DashboardScreen & summary cards
    ├── communication/            # CommunicationScreen, EmailSummary, NotificationTile
    ├── transportation/           # TransportationScreen & RideStatusCard
    ├── weather/                  # WeatherScreen & WeatherInfo
    └── music/                    # MusicScreen & MusicPlayerControls
```

---

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
