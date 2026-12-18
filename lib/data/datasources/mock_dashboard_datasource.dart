import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_music.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/music/data/music_model.dart';
import 'package:nexora_smart_dashboard/features/transportation/data/ride_model.dart';
import 'package:nexora_smart_dashboard/features/weather/data/weather_model.dart';

class MockDashboardDatasource {
  DashboardModel getDashboardData() {
    return const DashboardModel(
      userName: 'Alex',
      headerDate: 'Tue, Dec 16 • 08:42 AM',
      unreadCount: 3,
      priorityCount: 2,
      alertsCount: 3,
      inboxHighlight: 'Elena R.: Q1 Product Roadmap & Deck',
      activeRide: ActiveRide(
        title: 'Ride Arriving',
        statusLabel: 'On Time',
        driverSummary: 'Uber • Marcus V. • Polestar 2 (8XLR402)',
        etaMinutes: '4 min',
        etaClock: 'ETA 08:46',
        pickup: '450 Mission St',
        dropoff: 'SFO Terminal 2',
        tripDuration: '22 min',
        driverName: 'Marcus Vance',
        driverPhone: '+1 (415) 555-0192',
        rating: '4.96 ★',
        vehicleModel: 'Polestar 2 • Midnight',
        plateNumber: '8XLR402',
      ),
      weather: WeatherSummary(
        city: 'San Francisco, CA',
        district: 'SoMa District',
        updatedTime: '08:42 AM',
        currentTemp: '64°',
        condition: 'Partly Cloudy',
        highLowFeels: 'H: 66°F  •  L: 52°F  •  Feels like 62°',
        humidity: '62%',
        windSpeed: '14 mph',
        uvIndex: '3 Low',
        advisoryTitle: 'Bay Wind Advisory',
        advisoryUntil: 'Until 16:00',
        advisoryDescription:
            'West gusts 22–28 mph expected along Embarcadero and bayfront corridors this afternoon.',
        hourly: [
          HourlyForecastItem(
            time: 'Now',
            temp: '64°',
            svgIcon: AppIcons.cloudSun,
            isCurrent: true,
          ),
          HourlyForecastItem(
            time: '10 AM',
            temp: '65°',
            svgIcon: AppIcons.sun,
          ),
          HourlyForecastItem(
            time: '12 PM',
            temp: '66°',
            svgIcon: AppIcons.sun,
            isWarm: true,
          ),
          HourlyForecastItem(
            time: '2 PM',
            temp: '63°',
            svgIcon: AppIcons.wind,
          ),
          HourlyForecastItem(
            time: '4 PM',
            temp: '59°',
            svgIcon: AppIcons.cloud,
          ),
        ],
        daily: [
          DailyForecastItem(
            day: 'Today',
            svgIcon: AppIcons.cloudSun,
            lowTemp: '52°',
            highTemp: '66°',
            barStart: 0.0,
            barEnd: 0.75,
          ),
          DailyForecastItem(
            day: 'Wed',
            svgIcon: AppIcons.sun,
            lowTemp: '50°',
            highTemp: '68°',
            barStart: 0.0,
            barEnd: 0.80,
            isWarm: true,
          ),
          DailyForecastItem(
            day: 'Thu',
            svgIcon: AppIcons.cloud,
            lowTemp: '49°',
            highTemp: '58°',
            barStart: 0.0,
            barEnd: 0.55,
          ),
          DailyForecastItem(
            day: 'Fri',
            svgIcon: AppIcons.cloudSun,
            lowTemp: '51°',
            highTemp: '62°',
            barStart: 0.0,
            barEnd: 0.68,
          ),
          DailyForecastItem(
            day: 'Sat',
            svgIcon: AppIcons.sun,
            lowTemp: '53°',
            highTemp: '69°',
            barStart: 0.0,
            barEnd: 0.85,
            isWarm: true,
          ),
        ],
      ),
      music: MusicSummary(
        stationLabel: 'NEXORA Music • MP3',
        currentTrack: TrackItem(
          title: '12 Bore',
          artist: 'Nijjar',
          duration: '3:30',
          audioPath: AppMusic.bore12,
          imageUrl: AppMusic.bore12Image,
        ),
        elapsed: '0:00',
        qualityLabel: 'MP3 Audio',
        progress: 0.0,
        upNext: [
          TrackItem(
            title: 'Ace Mashup',
            artist: 'Shubh, Diljit, Karan Aujla',
            duration: '3:45',
            audioPath: AppMusic.aceMashup,
            imageUrl: AppMusic.aceMashupImage,
          ),
          TrackItem(
            title: "Don't Test",
            artist: 'Gurinder Gill & Gminxr',
            duration: '3:20',
            audioPath: AppMusic.dontTest,
            imageUrl: AppMusic.dontTestImage,
          ),
          TrackItem(
            title: 'FUNKY',
            artist: 'Duryodhan',
            duration: '3:15',
            audioPath: AppMusic.funky,
            imageUrl: AppMusic.funkyImage,
          ),
          TrackItem(
            title: 'Tedi Medi',
            artist: 'Sumit Parta',
            duration: '3:10',
            audioPath: AppMusic.tediMedi,
            imageUrl: AppMusic.tediMediImage,
          ),
        ],
      ),
      notifications: [
        NotificationItem(
          title: 'Board Sync Moved to 10:30 AM',
          subtitle: 'Calendar • Studio B & Meet',
          timeAgo: '12m',
          svgIcon: AppIcons.calendar,
          type: NotificationType.calendar,
        ),
        NotificationItem(
          title: 'Bay Wind Advisory Until 4:00 PM',
          subtitle: 'Weather • Gusts up to 28 mph',
          timeAgo: '28m',
          svgIcon: AppIcons.wind,
          type: NotificationType.weather,
        ),
        NotificationItem(
          title: 'Stripe Payout #4092 Settled',
          subtitle: 'Finance • \$18,450.00 deposited',
          timeAgo: '41m',
          svgIcon: AppIcons.banknote,
          type: NotificationType.finance,
        ),
      ],
      emails: [
        EmailMessage(
          sender: 'Elena Rostova',
          subject: 'Q1 Product Roadmap & Investor Deck',
          preview:
              'Attached the finalized Series A slides and updated telemetry benchmarks ahead of tomorrow\'s partner call.',
          time: '08:30',
          isUnread: true,
          isPriority: true,
        ),
        EmailMessage(
          sender: 'Stripe Billing',
          subject: 'Payout #4092 Settled (\$18,450.00)',
          preview:
              'Your scheduled payout has cleared and is now available in your Silicon Valley Commercial checking account.',
          time: '08:01',
          isUnread: true,
          isPriority: true,
          isBlueDot: true,
        ),
        EmailMessage(
          sender: 'Liam Chen',
          subject: 'Nexora v2 Mobile Motion Specs',
          preview:
              'Updated the bottom dock spring curve and shared card transitions for iOS and Android parity.',
          time: '07:40',
          isUnread: true,
        ),
        EmailMessage(
          sender: 'Sarah Jenkins',
          subject: 'Board Sync Agenda & Notes',
          preview:
              'Confirmed Studio B for 10:30 AM. Let me know if you want to review the Q4 retention cohort first.',
          time: 'Yesterday',
        ),
      ],
      timeline: [
        TimelineEvent(
          title: 'Driver Marcus V. Dispatched',
          subtitle: 'Polestar 2 en route to 450 Mission St.',
          time: '08:38',
          svgIcon: AppIcons.carFront,
        ),
        TimelineEvent(
          title: 'Calendar Update',
          subtitle: 'Board Sync moved from 10:00 AM to 10:30 AM.',
          time: '08:30',
          svgIcon: AppIcons.calendar,
        ),
        TimelineEvent(
          title: 'Weather Advisory Issued',
          subtitle: 'San Francisco Bay gusts up to 28 mph until 4:00 PM.',
          time: '08:14',
          svgIcon: AppIcons.triangleExclamation,
          isWarning: true,
        ),
      ],
      upcomingRides: [
        RideHistoryItem(
          routeTitle: 'Home → SFO International',
          subtitle: 'Wed, Dec 17 • 07:30 AM • Exec Sedan',
          price: '\$58.00',
          svgIcon: AppIcons.planeTakeoff,
        ),
        RideHistoryItem(
          routeTitle: '450 Mission St → Ferry Building',
          subtitle: 'Thu, Dec 18 • 06:15 PM • Comfort EV',
          price: '\$16.50',
          svgIcon: AppIcons.buildingComplex,
          isAccentIcon: true,
        ),
      ],
      tripHistory: [
        RideHistoryItem(
          routeTitle: 'Hayes Valley → 450 Mission St',
          subtitle: 'Dec 15 • 09:12 AM • Completed',
          price: '\$18.40',
        ),
        RideHistoryItem(
          routeTitle: 'Palo Alto Caltrain → Sand Hill Rd',
          subtitle: 'Dec 13 • 02:45 PM • Completed',
          price: '\$29.80',
        ),
        RideHistoryItem(
          routeTitle: 'SFO Terminal 2 → Pacific Heights',
          subtitle: 'Dec 11 • 08:20 PM • Completed',
          price: '\$54.20',
        ),
      ],
    );
  }
}
