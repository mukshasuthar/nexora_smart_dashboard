// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'NEXORA';

  @override
  String goodMorning(Object name) {
    return 'Good morning, $name';
  }

  @override
  String goodAfternoon(Object name) {
    return 'Good afternoon, $name';
  }

  @override
  String goodEvening(Object name) {
    return 'Good evening, $name';
  }

  @override
  String goodNight(Object name) {
    return 'Good night, $name';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navActivity => 'Activity';

  @override
  String get navTransport => 'Transport';

  @override
  String get navWeather => 'Weather';

  @override
  String get navMusic => 'Music';

  @override
  String get navProfile => 'Profile';

  @override
  String get communicationTitle => 'Communication';

  @override
  String get transportationTitle => 'Transportation';

  @override
  String get weatherTitle => 'Weather';

  @override
  String get musicTitle => 'Music';

  @override
  String get profileTitle => 'Profile';

  @override
  String get userDetails => 'User Details';

  @override
  String get editProfile => 'Edit';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get favoriteSongs => 'Favorite Songs';

  @override
  String get noFavoriteSongs =>
      'No favorite songs yet. Tap the heart icon on Music to add.';

  @override
  String get appearanceTheme => 'App Theme';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String get languageSection => 'Language';

  @override
  String get notificationsSection => 'Notifications';

  @override
  String get notifPriorityEmails => 'Priority Emails';

  @override
  String get notifPriorityEmailsSub => 'Alerts for urgent inbox messages';

  @override
  String get notifRideUpdates => 'Ride Updates';

  @override
  String get notifRideUpdatesSub => 'Driver dispatch and arrival ETAs';

  @override
  String get notifWeatherAlerts => 'Weather Advisories';

  @override
  String get notifWeatherAlertsSub => 'Severe wind and rain warnings';

  @override
  String get notifMusicDigest => 'Music & Updates';

  @override
  String get notifMusicDigestSub => 'Now playing and daily summary';

  @override
  String get replayOnboarding => 'Replay Onboarding';

  @override
  String get recentNotifications => 'Recent Notifications';

  @override
  String get seeAll => 'See all';

  @override
  String get firstSetup => 'First Setup';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get goDashboard => 'Go Dashboard';

  @override
  String get featureEmail => 'Email';

  @override
  String get featureRides => 'Rides';

  @override
  String get welcomeTitle => 'Welcome to NEXORA';

  @override
  String get welcomeSubtitle =>
      'Your daily command center. Bring inbox updates, live rides, weather, and music into one calm view.';

  @override
  String get cardCommTitle => 'Communication & Alerts';

  @override
  String get cardCommSub => 'Unread mail & priority feed';

  @override
  String get cardRideTitle => 'Ride-Sharing & Transit';

  @override
  String get cardRideSub => 'Live ETAs & upcoming trips';

  @override
  String get cardWeatherTitle => 'Local Weather';

  @override
  String get cardWeatherSub => 'Forecasts & wind advisories';

  @override
  String get cardMusicTitle => 'Music & Playback';

  @override
  String get cardMusicSub => 'Mini player & queue controls';

  @override
  String get pickCardsTitle => 'Pick Your Daily Cards';

  @override
  String get pickCardsSubtitle =>
      'Choose the services you want on your home dashboard. You can add more anytime.';

  @override
  String get permLocationTitle => 'Location Access';

  @override
  String get permLocationSub =>
      'Powers local weather forecasts and accurate ride pickup points.';

  @override
  String get permNotifTitle => 'Priority Notifications';

  @override
  String get permNotifSub =>
      'Surfaces arriving rides, urgent emails, and weather advisories first.';

  @override
  String get readyTitle => 'Ready When You Are';

  @override
  String get readySubtitle =>
      'Your unified smart dashboard is configured and ready for your first morning briefing.';

  @override
  String get trackRide => 'Track Ride';

  @override
  String get rideArriving => 'Ride Arriving';

  @override
  String get onTime => 'On Time';

  @override
  String get weatherLabel => 'Weather';

  @override
  String get tempCloudyShort => 'F • Cloudy';

  @override
  String get windAdvisory => 'Wind Advisory';

  @override
  String get inboxLabel => 'Inbox';

  @override
  String priorityCountLabel(int count) {
    return '$count Priority';
  }

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get paused => 'Paused';

  @override
  String unreadPrioritySummary(int unread, int priority) {
    return '$unread unread • $priority priority';
  }

  @override
  String get unreadLabel => 'Unread';

  @override
  String get priorityLabel => 'Priority';

  @override
  String get alertsLabel => 'Alerts';

  @override
  String get filterAll => 'All';

  @override
  String filterUnreadCount(int count) {
    return 'Unread ($count)';
  }

  @override
  String get filterTimeline => 'Timeline';

  @override
  String get inboxMessages => 'Inbox Messages';

  @override
  String get updatedAgo => 'Updated 2m ago';

  @override
  String get allCaughtUp => 'All caught up! No unread messages.';

  @override
  String get activityTimeline => 'Activity Timeline';

  @override
  String get todayLabel => 'Today';

  @override
  String get closeLabel => 'Close';

  @override
  String liveEta(String eta) {
    return 'Live • ETA $eta';
  }

  @override
  String arrivingIn(String eta) {
    return 'Arriving in $eta';
  }

  @override
  String get pickupLabel => 'PICKUP';

  @override
  String get dropoffLabel => 'DROPOFF';

  @override
  String get upcomingRides => 'Upcoming Rides';

  @override
  String scheduledCount(int count) {
    return '$count Scheduled';
  }

  @override
  String get recentTripHistory => 'Recent Trip History';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String callingDriver(String name) {
    return 'Calling $name...';
  }

  @override
  String openingChatWith(String name) {
    return 'Opening chat with $name...';
  }

  @override
  String get humidityLabel => 'Humidity';

  @override
  String get windLabel => 'Wind';

  @override
  String get uvIndexLabel => 'UV Index';

  @override
  String get hourlyForecast => 'Hourly Forecast';

  @override
  String get sevenDayForecast => '7-Day Forecast';

  @override
  String get nowLabel => 'Now';

  @override
  String get upNextLabel => 'UP NEXT';

  @override
  String nowPlayingTrack(String title) {
    return 'Now playing $title';
  }

  @override
  String get fieldName => 'Name';

  @override
  String get fieldRoleCity => 'Role & City';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get changesSaved => 'Changes saved';

  @override
  String get onlineLabel => 'Online';

  @override
  String get typeMessageHint => 'Type a message...';

  @override
  String get quickReplyPickup => 'I\'m at the pickup point';

  @override
  String get quickReplyWait => 'Be there in 2 mins';

  @override
  String get quickReplyThanks => 'Thanks, see you soon!';

  @override
  String get driverAutoReply =>
      'Got it! Pulling up outside 450 Mission St shortly.';

  @override
  String get replyLabel => 'Reply';

  @override
  String get moreSettings => 'More Settings';

  @override
  String get emailReplyReceived => 'Received, thanks!';

  @override
  String get emailReplyReview => 'Will review shortly';

  @override
  String get emailReplyDiscuss => 'Let\'s discuss today';

  @override
  String get emailAutoReply =>
      'Thanks! Got your message and I\'ll follow up shortly.';

  @override
  String get chatDriverGreeting =>
      'Hi Alex, I\'m 4 min away in a Midnight Polestar 2 (8XLR402).';

  @override
  String get chatUserReply =>
      'Great, I\'m near the main entrance at 450 Mission St.';
}
