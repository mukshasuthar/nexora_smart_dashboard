import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/controllers/app_settings_controller.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  final AppSettingsController settingsController;

  const NotificationsSettingsScreen({
    super.key,
    required this.settingsController,
  });

  @override
  State<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  late bool _priorityEmails;
  late bool _rideUpdates;
  late bool _weatherAlerts;
  late bool _musicDigest;

  @override
  void initState() {
    super.initState();
    _priorityEmails = widget.settingsController.priorityEmails;
    _rideUpdates = widget.settingsController.rideUpdates;
    _weatherAlerts = widget.settingsController.weatherAlerts;
    _musicDigest = widget.settingsController.musicDigest;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: CustomAppBar.simple(title: t.notificationsSection),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Column(
                      children: [
                        AppSwitchTile(
                          title: t.notifPriorityEmails,
                          subtitle: t.notifPriorityEmailsSub,
                          svgIcon: AppIcons.mail,
                          value: _priorityEmails,
                          onChanged: (v) => setState(() => _priorityEmails = v),
                          showDivider: true,
                        ),
                        AppSwitchTile(
                          title: t.notifRideUpdates,
                          subtitle: t.notifRideUpdatesSub,
                          svgIcon: AppIcons.carFront,
                          value: _rideUpdates,
                          onChanged: (v) => setState(() => _rideUpdates = v),
                          showDivider: true,
                        ),
                        AppSwitchTile(
                          title: t.notifWeatherAlerts,
                          subtitle: t.notifWeatherAlertsSub,
                          svgIcon: AppIcons.wind,
                          value: _weatherAlerts,
                          onChanged: (v) => setState(() => _weatherAlerts = v),
                          showDivider: true,
                        ),
                        AppSwitchTile(
                          title: t.notifMusicDigest,
                          subtitle: t.notifMusicDigestSub,
                          svgIcon: AppIcons.audioLines,
                          value: _musicDigest,
                          onChanged: (v) => setState(() => _musicDigest = v),
                          showDivider: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AppSpacing.h16,
              AppButton(
                text: t.saveChanges,
                width: double.infinity,
                onPressed: () {
                  widget.settingsController.setPriorityEmails(_priorityEmails);
                  widget.settingsController.setRideUpdates(_rideUpdates);
                  widget.settingsController.setWeatherAlerts(_weatherAlerts);
                  widget.settingsController.setMusicDigest(_musicDigest);
                  Navigator.pop(context);
                  context.showSnack(t.changesSaved);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
