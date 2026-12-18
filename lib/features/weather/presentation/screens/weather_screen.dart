import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/weather/data/weather_model.dart';
import 'package:nexora_smart_dashboard/features/weather/presentation/widgets/weather_info.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class WeatherScreen extends StatefulWidget {
  final WeatherSummary weather;
  final int? unreadCount;
  final VoidCallback? onBellTap;

  const WeatherScreen({
    super.key,
    required this.weather,
    this.unreadCount,
    this.onBellTap,
  });

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  int _selectedHourIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final weather = widget.weather;
    final warningFg = AppColors.warningFg(context);
    final warningBg = AppColors.warningBg(context);

    return Scaffold(
      appBar: CustomAppBar(
        topSubtitle: weather.city,
        title: t.weatherTitle,
        showBackButton: true,
        showBell: widget.onBellTap != null,
        unreadCount: widget.unreadCount,
        onBellTap: widget.onBellTap,
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WeatherInfo(weather: weather),
            AppSpacing.h16,
            AppCard(
              color: warningBg,
              borderColor: warningFg.withValues(alpha: 0.55),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppIcon(
                    svgPath: AppIcons.triangleExclamation,
                    size: 18,
                    color: warningFg,
                  ),
                  AppSpacing.w12,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: AppText(
                                weather.advisoryTitle,
                                style: AppTextStyles.titleMd,
                                color: warningFg,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            AppSpacing.w8,
                            AppText(
                              weather.advisoryUntil,
                              style: AppTextStyles.monoSm,
                              color: warningFg,
                              useTabularNums: true,
                            ),
                          ],
                        ),
                        AppSpacing.h8,
                        AppText(
                          weather.advisoryDescription,
                          style: AppTextStyles.bodySm,
                          color: scheme.onSurface,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.h20,
            SectionHeader(title: t.hourlyForecast),
            AppSpacing.h12,
            SizedBox(
              height: 112,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: weather.hourly.length,
                separatorBuilder: (_, _) => AppSpacing.w8,
                itemBuilder: (context, index) {
                  final item = weather.hourly[index];
                  final isSelected = index == _selectedHourIndex;
                  final timeLabel = item.time == 'Now' ? t.nowLabel : item.time;
                  return AppCard(
                    width: 74,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.md,
                    ),
                    borderRadius: AppConstants.radiusMd,
                    isSelected: isSelected,
                    onTap: () => setState(() => _selectedHourIndex = index),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          timeLabel,
                          style: AppTextStyles.labelSm,
                          color: isSelected
                              ? scheme.primary
                              : scheme.onSurfaceVariant,
                        ),
                        AppIcon(
                          svgPath: item.svgIcon,
                          size: 20,
                          color: item.isWarm
                              ? warningFg
                              : (isSelected
                                    ? scheme.primary
                                    : scheme.secondary),
                        ),
                        AppText(
                          item.temp,
                          style: AppTextStyles.titleMd,
                          useTabularNums: true,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            AppSpacing.h20,
            SectionHeader(title: t.sevenDayForecast),
            AppSpacing.h12,
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                children: List.generate(weather.daily.length, (index) {
                  final day = weather.daily[index];
                  final dayLabel = day.day == 'Today' ? t.todayLabel : day.day;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 56,
                              child: AppText(
                                dayLabel,
                                style: AppTextStyles.titleSm,
                              ),
                            ),
                            AppIcon(
                              svgPath: day.svgIcon,
                              size: 18,
                              color: day.isWarm ? warningFg : scheme.secondary,
                            ),
                            AppSpacing.w16,
                            AppText(
                              day.lowTemp,
                              style: AppTextStyles.monoSm,
                              useTabularNums: true,
                            ),
                            AppSpacing.w12,
                            Expanded(
                              child: AppProgressBar(
                                value: day.barEnd,
                                startFraction: day.barStart,
                                height: 6,
                                gradient: LinearGradient(
                                  colors: day.isWarm
                                      ? [scheme.secondary, warningFg]
                                      : [scheme.secondary, scheme.primary],
                                ),
                              ),
                            ),
                            AppSpacing.w12,
                            AppText(
                              day.highTemp,
                              style: AppTextStyles.monoSm,
                              color: scheme.onSurface,
                              useTabularNums: true,
                            ),
                          ],
                        ),
                      ),
                      if (index < weather.daily.length - 1) const Divider(),
                    ],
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
