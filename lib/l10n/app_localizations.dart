import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'NEXORA'**
  String get appName;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String goodMorning(Object name);

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String goodAfternoon(Object name);

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String goodEvening(Object name);

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good night, {name}'**
  String goodNight(Object name);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// No description provided for @navTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get navTransport;

  /// No description provided for @navWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get navWeather;

  /// No description provided for @navMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get navMusic;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @communicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get communicationTitle;

  /// No description provided for @transportationTitle.
  ///
  /// In en, this message translates to:
  /// **'Transportation'**
  String get transportationTitle;

  /// No description provided for @weatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherTitle;

  /// No description provided for @musicTitle.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get musicTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editProfile;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @favoriteSongs.
  ///
  /// In en, this message translates to:
  /// **'Favorite Songs'**
  String get favoriteSongs;

  /// No description provided for @noFavoriteSongs.
  ///
  /// In en, this message translates to:
  /// **'No favorite songs yet. Tap the heart icon on Music to add.'**
  String get noFavoriteSongs;

  /// No description provided for @appearanceTheme.
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get appearanceTheme;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @notificationsSection.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsSection;

  /// No description provided for @notifPriorityEmails.
  ///
  /// In en, this message translates to:
  /// **'Priority Emails'**
  String get notifPriorityEmails;

  /// No description provided for @notifPriorityEmailsSub.
  ///
  /// In en, this message translates to:
  /// **'Alerts for urgent inbox messages'**
  String get notifPriorityEmailsSub;

  /// No description provided for @notifRideUpdates.
  ///
  /// In en, this message translates to:
  /// **'Ride Updates'**
  String get notifRideUpdates;

  /// No description provided for @notifRideUpdatesSub.
  ///
  /// In en, this message translates to:
  /// **'Driver dispatch and arrival ETAs'**
  String get notifRideUpdatesSub;

  /// No description provided for @notifWeatherAlerts.
  ///
  /// In en, this message translates to:
  /// **'Weather Advisories'**
  String get notifWeatherAlerts;

  /// No description provided for @notifWeatherAlertsSub.
  ///
  /// In en, this message translates to:
  /// **'Severe wind and rain warnings'**
  String get notifWeatherAlertsSub;

  /// No description provided for @notifMusicDigest.
  ///
  /// In en, this message translates to:
  /// **'Music & Updates'**
  String get notifMusicDigest;

  /// No description provided for @notifMusicDigestSub.
  ///
  /// In en, this message translates to:
  /// **'Now playing and daily summary'**
  String get notifMusicDigestSub;

  /// No description provided for @replayOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Replay Onboarding'**
  String get replayOnboarding;

  /// No description provided for @recentNotifications.
  ///
  /// In en, this message translates to:
  /// **'Recent Notifications'**
  String get recentNotifications;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @firstSetup.
  ///
  /// In en, this message translates to:
  /// **'First Setup'**
  String get firstSetup;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @goDashboard.
  ///
  /// In en, this message translates to:
  /// **'Go Dashboard'**
  String get goDashboard;

  /// No description provided for @featureEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get featureEmail;

  /// No description provided for @featureRides.
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get featureRides;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to NEXORA'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily command center. Bring inbox updates, live rides, weather, and music into one calm view.'**
  String get welcomeSubtitle;

  /// No description provided for @cardCommTitle.
  ///
  /// In en, this message translates to:
  /// **'Communication & Alerts'**
  String get cardCommTitle;

  /// No description provided for @cardCommSub.
  ///
  /// In en, this message translates to:
  /// **'Unread mail & priority feed'**
  String get cardCommSub;

  /// No description provided for @cardRideTitle.
  ///
  /// In en, this message translates to:
  /// **'Ride-Sharing & Transit'**
  String get cardRideTitle;

  /// No description provided for @cardRideSub.
  ///
  /// In en, this message translates to:
  /// **'Live ETAs & upcoming trips'**
  String get cardRideSub;

  /// No description provided for @cardWeatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Local Weather'**
  String get cardWeatherTitle;

  /// No description provided for @cardWeatherSub.
  ///
  /// In en, this message translates to:
  /// **'Forecasts & wind advisories'**
  String get cardWeatherSub;

  /// No description provided for @cardMusicTitle.
  ///
  /// In en, this message translates to:
  /// **'Music & Playback'**
  String get cardMusicTitle;

  /// No description provided for @cardMusicSub.
  ///
  /// In en, this message translates to:
  /// **'Mini player & queue controls'**
  String get cardMusicSub;

  /// No description provided for @pickCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick Your Daily Cards'**
  String get pickCardsTitle;

  /// No description provided for @pickCardsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the services you want on your home dashboard. You can add more anytime.'**
  String get pickCardsSubtitle;

  /// No description provided for @permLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Access'**
  String get permLocationTitle;

  /// No description provided for @permLocationSub.
  ///
  /// In en, this message translates to:
  /// **'Powers local weather forecasts and accurate ride pickup points.'**
  String get permLocationSub;

  /// No description provided for @permNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Priority Notifications'**
  String get permNotifTitle;

  /// No description provided for @permNotifSub.
  ///
  /// In en, this message translates to:
  /// **'Surfaces arriving rides, urgent emails, and weather advisories first.'**
  String get permNotifSub;

  /// No description provided for @readyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready When You Are'**
  String get readyTitle;

  /// No description provided for @readySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your unified smart dashboard is configured and ready for your first morning briefing.'**
  String get readySubtitle;

  /// No description provided for @trackRide.
  ///
  /// In en, this message translates to:
  /// **'Track Ride'**
  String get trackRide;

  /// No description provided for @rideArriving.
  ///
  /// In en, this message translates to:
  /// **'Ride Arriving'**
  String get rideArriving;

  /// No description provided for @onTime.
  ///
  /// In en, this message translates to:
  /// **'On Time'**
  String get onTime;

  /// No description provided for @weatherLabel.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherLabel;

  /// No description provided for @tempCloudyShort.
  ///
  /// In en, this message translates to:
  /// **'F • Cloudy'**
  String get tempCloudyShort;

  /// No description provided for @windAdvisory.
  ///
  /// In en, this message translates to:
  /// **'Wind Advisory'**
  String get windAdvisory;

  /// No description provided for @inboxLabel.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inboxLabel;

  /// No description provided for @priorityCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Priority'**
  String priorityCountLabel(int count);

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @unreadPrioritySummary.
  ///
  /// In en, this message translates to:
  /// **'{unread} unread • {priority} priority'**
  String unreadPrioritySummary(int unread, int priority);

  /// No description provided for @unreadLabel.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unreadLabel;

  /// No description provided for @priorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priorityLabel;

  /// No description provided for @alertsLabel.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsLabel;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'Unread ({count})'**
  String filterUnreadCount(int count);

  /// No description provided for @filterTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get filterTimeline;

  /// No description provided for @inboxMessages.
  ///
  /// In en, this message translates to:
  /// **'Inbox Messages'**
  String get inboxMessages;

  /// No description provided for @updatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated 2m ago'**
  String get updatedAgo;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up! No unread messages.'**
  String get allCaughtUp;

  /// No description provided for @activityTimeline.
  ///
  /// In en, this message translates to:
  /// **'Activity Timeline'**
  String get activityTimeline;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @closeLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeLabel;

  /// No description provided for @liveEta.
  ///
  /// In en, this message translates to:
  /// **'Live • ETA {eta}'**
  String liveEta(String eta);

  /// No description provided for @arrivingIn.
  ///
  /// In en, this message translates to:
  /// **'Arriving in {eta}'**
  String arrivingIn(String eta);

  /// No description provided for @pickupLabel.
  ///
  /// In en, this message translates to:
  /// **'PICKUP'**
  String get pickupLabel;

  /// No description provided for @dropoffLabel.
  ///
  /// In en, this message translates to:
  /// **'DROPOFF'**
  String get dropoffLabel;

  /// No description provided for @upcomingRides.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Rides'**
  String get upcomingRides;

  /// No description provided for @scheduledCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Scheduled'**
  String scheduledCount(int count);

  /// No description provided for @recentTripHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent Trip History'**
  String get recentTripHistory;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7Days;

  /// No description provided for @callingDriver.
  ///
  /// In en, this message translates to:
  /// **'Calling {name}...'**
  String callingDriver(String name);

  /// No description provided for @openingChatWith.
  ///
  /// In en, this message translates to:
  /// **'Opening chat with {name}...'**
  String openingChatWith(String name);

  /// No description provided for @humidityLabel.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidityLabel;

  /// No description provided for @windLabel.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get windLabel;

  /// No description provided for @uvIndexLabel.
  ///
  /// In en, this message translates to:
  /// **'UV Index'**
  String get uvIndexLabel;

  /// No description provided for @hourlyForecast.
  ///
  /// In en, this message translates to:
  /// **'Hourly Forecast'**
  String get hourlyForecast;

  /// No description provided for @sevenDayForecast.
  ///
  /// In en, this message translates to:
  /// **'7-Day Forecast'**
  String get sevenDayForecast;

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowLabel;

  /// No description provided for @upNextLabel.
  ///
  /// In en, this message translates to:
  /// **'UP NEXT'**
  String get upNextLabel;

  /// No description provided for @nowPlayingTrack.
  ///
  /// In en, this message translates to:
  /// **'Now playing {title}'**
  String nowPlayingTrack(String title);

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldRoleCity.
  ///
  /// In en, this message translates to:
  /// **'Role & City'**
  String get fieldRoleCity;

  /// No description provided for @fieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// No description provided for @fieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get fieldPhone;

  /// No description provided for @changesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get changesSaved;

  /// No description provided for @onlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get onlineLabel;

  /// No description provided for @typeMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeMessageHint;

  /// No description provided for @quickReplyPickup.
  ///
  /// In en, this message translates to:
  /// **'I\'m at the pickup point'**
  String get quickReplyPickup;

  /// No description provided for @quickReplyWait.
  ///
  /// In en, this message translates to:
  /// **'Be there in 2 mins'**
  String get quickReplyWait;

  /// No description provided for @quickReplyThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks, see you soon!'**
  String get quickReplyThanks;

  /// No description provided for @driverAutoReply.
  ///
  /// In en, this message translates to:
  /// **'Got it! Pulling up outside 450 Mission St shortly.'**
  String get driverAutoReply;

  /// No description provided for @replyLabel.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replyLabel;

  /// No description provided for @moreSettings.
  ///
  /// In en, this message translates to:
  /// **'More Settings'**
  String get moreSettings;

  /// No description provided for @emailReplyReceived.
  ///
  /// In en, this message translates to:
  /// **'Received, thanks!'**
  String get emailReplyReceived;

  /// No description provided for @emailReplyReview.
  ///
  /// In en, this message translates to:
  /// **'Will review shortly'**
  String get emailReplyReview;

  /// No description provided for @emailReplyDiscuss.
  ///
  /// In en, this message translates to:
  /// **'Let\'s discuss today'**
  String get emailReplyDiscuss;

  /// No description provided for @emailAutoReply.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Got your message and I\'ll follow up shortly.'**
  String get emailAutoReply;

  /// No description provided for @chatDriverGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi Alex, I\'m 4 min away in a Midnight Polestar 2 (8XLR402).'**
  String get chatDriverGreeting;

  /// No description provided for @chatUserReply.
  ///
  /// In en, this message translates to:
  /// **'Great, I\'m near the main entrance at 450 Mission St.'**
  String get chatUserReply;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
