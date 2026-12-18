import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/music/data/music_model.dart';
import 'package:nexora_smart_dashboard/features/transportation/data/ride_model.dart';
import 'package:nexora_smart_dashboard/features/weather/data/weather_model.dart';

class DashboardModel {
  final String userName;
  final String headerDate;
  final int unreadCount;
  final int priorityCount;
  final int alertsCount;
  final String inboxHighlight;
  final ActiveRide activeRide;
  final WeatherSummary weather;
  final MusicSummary music;
  final List<NotificationItem> notifications;
  final List<EmailMessage> emails;
  final List<TimelineEvent> timeline;
  final List<RideHistoryItem> upcomingRides;
  final List<RideHistoryItem> tripHistory;

  const DashboardModel({
    required this.userName,
    required this.headerDate,
    required this.unreadCount,
    required this.priorityCount,
    required this.alertsCount,
    required this.inboxHighlight,
    required this.activeRide,
    required this.weather,
    required this.music,
    required this.notifications,
    required this.emails,
    required this.timeline,
    required this.upcomingRides,
    required this.tripHistory,
  });
}
