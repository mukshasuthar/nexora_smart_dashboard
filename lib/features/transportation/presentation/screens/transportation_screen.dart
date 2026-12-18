import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/utils/phone_helper.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/chat_screen.dart';
import 'package:nexora_smart_dashboard/features/transportation/presentation/widgets/ride_status_card.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class TransportationScreen extends StatelessWidget {
  final DashboardModel data;
  final int? unreadCount;
  final VoidCallback? onBellTap;

  const TransportationScreen({
    super.key,
    required this.data,
    this.unreadCount,
    this.onBellTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        topSubtitle: t.liveEta(data.activeRide.etaMinutes),
        title: t.transportationTitle,
        unreadCount: unreadCount ?? data.unreadCount,
        onBellTap: onBellTap,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RideStatusCard(
              ride: data.activeRide,
              onCallDriver: () => PhoneHelper.openDialPad(
                context,
                phoneNumber: data.activeRide.driverPhone,
                contactName: data.activeRide.driverName,
              ),
              onChatDriver: () => context.pushScreen(
                ChatScreen(
                  contactName: data.activeRide.driverName,
                  contactSubtitle:
                      '${data.activeRide.vehicleModel} • ${data.activeRide.plateNumber}',
                  contactPhone: data.activeRide.driverPhone,
                ),
              ),
            ),
            AppSpacing.h20,
            SectionHeader(
              title: t.upcomingRides,
              actionText: t.scheduledCount(data.upcomingRides.length),
              actionColor: scheme.secondary,
            ),
            AppSpacing.h12,
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: Column(
                children: List.generate(data.upcomingRides.length, (index) {
                  final ride = data.upcomingRides[index];
                  return AppListTile(
                    title: ride.routeTitle,
                    subtitle: ride.subtitle,
                    leadingSvg: ride.svgIcon,
                    leadingBgColor: ride.isAccentIcon
                        ? scheme.primary.withValues(alpha: 0.14)
                        : scheme.secondary.withValues(alpha: 0.14),
                    leadingIconColor: ride.isAccentIcon
                        ? scheme.primary
                        : scheme.secondary,
                    trailingText: ride.price,
                    trailingColor: scheme.onSurface,
                    showDivider: index < data.upcomingRides.length - 1,
                    onTap: () =>
                        context.showSnack('${ride.routeTitle} • ${ride.price}'),
                  );
                }),
              ),
            ),
            AppSpacing.h20,
            SectionHeader(title: t.recentTripHistory, actionText: t.last7Days),
            AppSpacing.h12,
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: Column(
                children: List.generate(data.tripHistory.length, (index) {
                  final trip = data.tripHistory[index];
                  return AppListTile(
                    title: trip.routeTitle,
                    subtitle: trip.subtitle,
                    trailingText: trip.price,
                    trailingColor: scheme.onSurface,
                    showDivider: index < data.tripHistory.length - 1,
                    onTap: () =>
                        context.showSnack('${trip.routeTitle} • ${trip.price}'),
                  );
                }),
              ),
            ),
            AppSpacing.h20,
          ],
        ),
      ),
    );
  }
}
