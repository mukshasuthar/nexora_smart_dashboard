import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/constants/app_strings.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_button.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

class AppHeader extends StatelessWidget {
  final String? brandLabel;
  final String? topSubtitle;
  final String title;
  final double? titleFontSize;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final bool showBell;
  final bool hasUnread;
  final int? unreadCount;
  final VoidCallback? onBellTap;
  final Widget? trailing;

  const AppHeader({
    super.key,
    this.brandLabel,
    this.topSubtitle,
    required this.title,
    this.titleFontSize,
    this.showBackButton = false,
    this.onBackTap,
    this.showBell = true,
    this.hasUnread = true,
    this.unreadCount,
    this.onBellTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (showBackButton) ...[
          AppButton.icon(
            icon: Icons.arrow_back_rounded,
            size: 40,
            backgroundColor: scheme.surfaceContainer,
            foregroundColor: scheme.onSurface,
            borderColor: scheme.outlineVariant,
            onPressed: onBackTap ?? () => Navigator.of(context).maybePop(),
          ),
          AppSpacing.w12,
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  AppText(
                    brandLabel ?? AppStrings.appName,
                    style: AppTextStyles.labelMd,
                    color: scheme.primary,
                    letterSpacing: 1.0,
                  ),
                  if (topSubtitle != null && topSubtitle!.isNotEmpty) ...[
                    AppSpacing.w8,
                    Flexible(
                      child: AppText(
                        '•  $topSubtitle',
                        style: AppTextStyles.monoSm,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
              AppSpacing.h4,
              AppText(
                title,
                style: AppTextStyles.headlineLg,
                fontSize: titleFontSize ?? 24,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          AppSpacing.w12,
          trailing!,
        ] else if (showBell) ...[
          AppSpacing.w12,
          _buildBellButton(context, scheme),
        ],
      ],
    );
  }

  Widget _buildBellButton(BuildContext context, ColorScheme scheme) {
    final count = unreadCount;
    final showCountBadge = count != null && count > 0;
    final showDotOnly = count == null && hasUnread;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppButton.icon(
          key: const Key('appbar_bell_btn'),
          svgIcon: AppIcons.bellRing,
          size: 42,
          iconSize: 20,
          backgroundColor: scheme.surfaceContainer,
          foregroundColor: scheme.onSurface,
          borderColor: scheme.outlineVariant,
          onPressed: onBellTap,
        ),
        if (showCountBadge)
          Positioned(
            right: -4,
            top: -4,
            child: AppContainer(
              key: const Key('appbar_bell_badge'),
              width: count <= 9 ? 19 : null,
              height: 19,
              padding: count <= 9
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(horizontal: 5),
              alignment: Alignment.center,
              color: scheme.primaryContainer,
              borderColor: Theme.of(context).scaffoldBackgroundColor,
              borderWidth: 1.5,
              borderRadius: AppConstants.radiusFull,
              child: AppText(
                count > 9 ? '9+' : '$count',
                style: AppTextStyles.labelSm,
                fontSize: 10,
                color: scheme.onPrimaryContainer,
                useTabularNums: true,
              ),
            ),
          )
        else if (showDotOnly)
          Positioned(
            right: 2,
            top: 2,
            child: AppContainer(
              width: 10,
              height: 10,
              color: AppColors.primary,
              borderColor: Theme.of(context).scaffoldBackgroundColor,
              borderWidth: 2,
              isCircle: true,
              child: const SizedBox.shrink(),
            ),
          ),
      ],
    );
  }
}
