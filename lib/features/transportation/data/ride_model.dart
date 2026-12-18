class ActiveRide {
  final String title;
  final String statusLabel;
  final String driverSummary;
  final String etaMinutes;
  final String etaClock;
  final String pickup;
  final String dropoff;
  final String tripDuration;
  final String driverName;
  final String driverPhone;
  final String rating;
  final String vehicleModel;
  final String plateNumber;

  const ActiveRide({
    required this.title,
    required this.statusLabel,
    required this.driverSummary,
    required this.etaMinutes,
    required this.etaClock,
    required this.pickup,
    required this.dropoff,
    required this.tripDuration,
    required this.driverName,
    this.driverPhone = '+1 (415) 555-0192',
    required this.rating,
    required this.vehicleModel,
    required this.plateNumber,
  });
}

class RideHistoryItem {
  final String routeTitle;
  final String subtitle;
  final String price;
  final String? svgIcon;
  final bool isAccentIcon;

  const RideHistoryItem({
    required this.routeTitle,
    required this.subtitle,
    required this.price,
    this.svgIcon,
    this.isAccentIcon = false,
  });
}
