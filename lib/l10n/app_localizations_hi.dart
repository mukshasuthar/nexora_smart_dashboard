// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'NEXORA';

  @override
  String goodMorning(Object name) {
    return 'सुप्रभात, $name';
  }

  @override
  String goodAfternoon(Object name) {
    return 'शुभ दोपहर, $name';
  }

  @override
  String goodEvening(Object name) {
    return 'शुभ संध्या, $name';
  }

  @override
  String goodNight(Object name) {
    return 'शुभ रात्रि, $name';
  }

  @override
  String get navHome => 'होम';

  @override
  String get navActivity => 'गतिविधि';

  @override
  String get navTransport => 'यात्रा';

  @override
  String get navWeather => 'मौसम';

  @override
  String get navMusic => 'संगीत';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get communicationTitle => 'संचार';

  @override
  String get transportationTitle => 'परिवहन';

  @override
  String get weatherTitle => 'मौसम';

  @override
  String get musicTitle => 'संगीत';

  @override
  String get profileTitle => 'प्रोफ़ाइल और सेटिंग्स';

  @override
  String get userDetails => 'उपयोगकर्ता विवरण';

  @override
  String get editProfile => 'संपादित करें';

  @override
  String get saveChanges => 'सहेजें';

  @override
  String get favoriteSongs => 'पसंदीदा गाने';

  @override
  String get noFavoriteSongs =>
      'अभी कोई पसंदीदा गाना नहीं है। जोड़ने के लिए दिल आइकन दबाएं।';

  @override
  String get appearanceTheme => 'ऐप थीम';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get languageSection => 'भाषा';

  @override
  String get notificationsSection => 'सूचनाएं';

  @override
  String get notifPriorityEmails => 'प्राथमिकता ईमेल';

  @override
  String get notifPriorityEmailsSub => 'जरूरी इनबॉक्स संदेशों के लिए अलर्ट';

  @override
  String get notifRideUpdates => 'राइड अपडेट्स';

  @override
  String get notifRideUpdatesSub => 'ड्राइवर और आगमन समय की सूचना';

  @override
  String get notifWeatherAlerts => 'मौसम चेतावनी';

  @override
  String get notifWeatherAlertsSub => 'तेज़ हवा और बारिश की चेतावनी';

  @override
  String get notifMusicDigest => 'संगीत और सारांश';

  @override
  String get notifMusicDigestSub => 'प्लेबैक और दैनिक सारांश';

  @override
  String get replayOnboarding => 'ऑनबोर्डिंग फिर देखें';

  @override
  String get recentNotifications => 'हाल की सूचनाएं';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get firstSetup => 'पहला सेटअप';

  @override
  String get skip => 'छोड़ें';

  @override
  String get next => 'आगे';

  @override
  String get goDashboard => 'डैशबोर्ड पर जाएं';

  @override
  String get featureEmail => 'ईमेल';

  @override
  String get featureRides => 'राइड्स';

  @override
  String get welcomeTitle => 'NEXORA में स्वागत है';

  @override
  String get welcomeSubtitle =>
      'आपका दैनिक कमांड सेंटर। ईमेल अपडेट्स, लाइव राइड्स, मौसम और संगीत को एक शांत व्यू में देखें।';

  @override
  String get cardCommTitle => 'संचार और अलर्ट';

  @override
  String get cardCommSub => 'अपठित मेल और प्राथमिकता फ़ीड';

  @override
  String get cardRideTitle => 'राइड-शेयरिंग और ट्रांज़िट';

  @override
  String get cardRideSub => 'लाइव ETA और आगामी यात्राएं';

  @override
  String get cardWeatherTitle => 'स्थानीय मौसम';

  @override
  String get cardWeatherSub => 'पूर्वानुमान और हवा की चेतावनी';

  @override
  String get cardMusicTitle => 'संगीत और प्लेबैक';

  @override
  String get cardMusicSub => 'मिनी प्लेयर और क्यू नियंत्रण';

  @override
  String get pickCardsTitle => 'अपने दैनिक कार्ड चुनें';

  @override
  String get pickCardsSubtitle =>
      'अपने होम डैशबोर्ड पर दिखने वाली सेवाएं चुनें। आप इन्हें कभी भी बदल सकते हैं।';

  @override
  String get permLocationTitle => 'लोकेशन अनुमति';

  @override
  String get permLocationSub => 'सटीक मौसम और राइड पिकअप पॉइंट के लिए उपयोगी।';

  @override
  String get permNotifTitle => 'प्राथमिकता सूचनाएं';

  @override
  String get permNotifSub =>
      'आने वाली राइड्स, ज़रूरी ईमेल और मौसम अलर्ट पहले दिखाता है।';

  @override
  String get readyTitle => 'आप पूरी तरह तैयार हैं';

  @override
  String get readySubtitle =>
      'आपका स्मार्ट डैशबोर्ड आपकी सुबह की ब्रीफिंग के लिए तैयार है।';

  @override
  String get trackRide => 'राइड ट्रैक करें';

  @override
  String get rideArriving => 'राइड आ रही है';

  @override
  String get onTime => 'समय पर';

  @override
  String get weatherLabel => 'मौसम';

  @override
  String get tempCloudyShort => 'F • बादल';

  @override
  String get windAdvisory => 'हवा चेतावनी';

  @override
  String get inboxLabel => 'इनबॉक्स';

  @override
  String priorityCountLabel(int count) {
    return '$count प्राथमिकता';
  }

  @override
  String get nowPlaying => 'अभी चल रहा है';

  @override
  String get paused => 'रुका हुआ';

  @override
  String unreadPrioritySummary(int unread, int priority) {
    return '$unread अपठित • $priority प्राथमिकता';
  }

  @override
  String get unreadLabel => 'अपठित';

  @override
  String get priorityLabel => 'प्राथमिकता';

  @override
  String get alertsLabel => 'अलर्ट';

  @override
  String get filterAll => 'सभी';

  @override
  String filterUnreadCount(int count) {
    return 'अपठित ($count)';
  }

  @override
  String get filterTimeline => 'टाइमलाइन';

  @override
  String get inboxMessages => 'इनबॉक्स संदेश';

  @override
  String get updatedAgo => '2 मिनट पहले अपडेट';

  @override
  String get allCaughtUp => 'सब पढ़ लिया! कोई अपठित संदेश नहीं।';

  @override
  String get activityTimeline => 'गतिविधि टाइमलाइन';

  @override
  String get todayLabel => 'आज';

  @override
  String get closeLabel => 'बंद करें';

  @override
  String liveEta(String eta) {
    return 'लाइव • ETA $eta';
  }

  @override
  String arrivingIn(String eta) {
    return '$eta में आ रही है';
  }

  @override
  String get pickupLabel => 'पिकअप';

  @override
  String get dropoffLabel => 'ड्रॉपऑफ';

  @override
  String get upcomingRides => 'आगामी राइड्स';

  @override
  String scheduledCount(int count) {
    return '$count निर्धारित';
  }

  @override
  String get recentTripHistory => 'पिछली यात्राएं';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String callingDriver(String name) {
    return '$name को कॉल कर रहे हैं...';
  }

  @override
  String openingChatWith(String name) {
    return '$name के साथ चैट खोल रहे हैं...';
  }

  @override
  String get humidityLabel => 'नमी';

  @override
  String get windLabel => 'हवा';

  @override
  String get uvIndexLabel => 'UV इंडेक्स';

  @override
  String get hourlyForecast => 'प्रति घंटा पूर्वानुमान';

  @override
  String get sevenDayForecast => '7-दिन का पूर्वानुमान';

  @override
  String get nowLabel => 'अभी';

  @override
  String get upNextLabel => 'अगला';

  @override
  String nowPlayingTrack(String title) {
    return 'अभी चल रहा है: $title';
  }

  @override
  String get fieldName => 'नाम';

  @override
  String get fieldRoleCity => 'पद और शहर';

  @override
  String get fieldEmail => 'ईमेल';

  @override
  String get fieldPhone => 'फ़ोन';

  @override
  String get changesSaved => 'बदलाव सहेजे गए';

  @override
  String get onlineLabel => 'ऑनलाइन';

  @override
  String get typeMessageHint => 'संदेश लिखें...';

  @override
  String get quickReplyPickup => 'मैं पिकअप पॉइंट पर हूँ';

  @override
  String get quickReplyWait => '2 मिनट में आ रहा हूँ';

  @override
  String get quickReplyThanks => 'धन्यवाद, जल्दी मिलते हैं!';

  @override
  String get driverAutoReply =>
      'समझ गया! मैं जल्द ही 450 Mission St के बाहर पहुँच रहा हूँ।';

  @override
  String get replyLabel => 'चैट करें';

  @override
  String get moreSettings => 'अन्य सेटिंग्स';

  @override
  String get emailReplyReceived => 'मिल गया, धन्यवाद!';

  @override
  String get emailReplyReview => 'जल्द समीक्षा करूँगा';

  @override
  String get emailReplyDiscuss => 'आज इस पर बात करते हैं';

  @override
  String get emailAutoReply =>
      'धन्यवाद! आपका संदेश मिल गया, मैं जल्द संपर्क करूँगा।';

  @override
  String get chatDriverGreeting =>
      'नमस्ते एलेक्स, मैं मिडनाइट पोलस्टार 2 (8XLR402) में 4 मिनट दूर हूँ।';

  @override
  String get chatUserReply =>
      'बढ़िया, मैं 450 मिशन स्ट्रीट के मुख्य प्रवेश द्वार के पास हूँ।';
}
