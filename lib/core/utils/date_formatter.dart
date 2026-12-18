import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class DateFormatter {
  DateFormatter._();

  static const List<String> _weekDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String formatSeconds(int totalSeconds) {
    final safeSeconds = totalSeconds < 0 ? 0 : totalSeconds;
    final minutes = safeSeconds ~/ 60;
    final seconds = (safeSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  static String formatHeaderDateTime(DateTime dateTime) {
    final dayName = _weekDays[dateTime.weekday - 1];
    final monthName = _months[dateTime.month - 1];
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    final rawHour = dateTime.hour % 12;
    final hour12 = rawHour == 0 ? 12 : rawHour;
    final hourText = hour12.toString().padLeft(2, '0');
    final minuteText = dateTime.minute.toString().padLeft(2, '0');

    return '$dayName, $monthName ${dateTime.day} • $hourText:$minuteText $period';
  }

  static String greetingForHour(int hour, String name, AppLocalizations t) {
    if (hour >= 5 && hour < 12) {
      return t.goodMorning(name);
    }
    if (hour >= 12 && hour < 17) {
      return t.goodAfternoon(name);
    }
    if (hour >= 17 && hour < 21) {
      return t.goodEvening(name);
    }
    return t.goodNight(name);
  }
}
