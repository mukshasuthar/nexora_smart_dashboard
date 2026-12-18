class HourlyForecastItem {
  final String time;
  final String temp;
  final String svgIcon;
  final bool isCurrent;
  final bool isWarm;

  const HourlyForecastItem({
    required this.time,
    required this.temp,
    required this.svgIcon,
    this.isCurrent = false,
    this.isWarm = false,
  });
}

class DailyForecastItem {
  final String day;
  final String svgIcon;
  final String lowTemp;
  final String highTemp;
  final double barStart;
  final double barEnd;
  final bool isWarm;

  const DailyForecastItem({
    required this.day,
    required this.svgIcon,
    required this.lowTemp,
    required this.highTemp,
    required this.barStart,
    required this.barEnd,
    this.isWarm = false,
  });
}

class WeatherSummary {
  final String city;
  final String district;
  final String updatedTime;
  final String currentTemp;
  final String condition;
  final String highLowFeels;
  final String humidity;
  final String windSpeed;
  final String uvIndex;
  final String advisoryTitle;
  final String advisoryUntil;
  final String advisoryDescription;
  final List<HourlyForecastItem> hourly;
  final List<DailyForecastItem> daily;

  const WeatherSummary({
    required this.city,
    required this.district,
    required this.updatedTime,
    required this.currentTemp,
    required this.condition,
    required this.highLowFeels,
    required this.humidity,
    required this.windSpeed,
    required this.uvIndex,
    required this.advisoryTitle,
    required this.advisoryUntil,
    required this.advisoryDescription,
    required this.hourly,
    required this.daily,
  });
}
