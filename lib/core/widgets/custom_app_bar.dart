import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/constants/app_strings.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_badge.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_button.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_header.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text_button.dart';

enum _AppBarType { dashboard, onboarding, simple }

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final _AppBarType _type;
  final String title;
  final double? titleFontSize;
  final String? brandLabel;
  final String? topSubtitle;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final bool showBell;
  final bool hasUnread;
  final int? unreadCount;
  final VoidCallback? onBellTap;
  final String? badgeText;
  final String? actionText;
  final VoidCallback? onActionTap;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double height;

  const CustomAppBar({
    super.key,
    required this.title,
    this.titleFontSize,
    this.brandLabel,
    this.topSubtitle,
    this.showBackButton = false,
    this.onBackTap,
    this.showBell = true,
    this.hasUnread = true,
    this.unreadCount,
    this.onBellTap,
    this.backgroundColor,
    this.height = 84,
  }) : _type = _AppBarType.dashboard,
       badgeText = null,
       actionText = null,
       onActionTap = null,
       actions = null;

  const CustomAppBar.onboarding({
    super.key,
    this.brandLabel,
    this.badgeText,
    this.actionText,
    this.onActionTap,
    this.backgroundColor,
    this.height = 56,
  }) : _type = _AppBarType.onboarding,
       title = '',
       titleFontSize = null,
       topSubtitle = null,
       showBackButton = false,
       onBackTap = null,
       showBell = false,
       hasUnread = false,
       unreadCount = null,
       onBellTap = null,
       actions = null;

  const CustomAppBar.simple({
    super.key,
    required this.title,
    this.titleFontSize,
    this.showBackButton = true,
    this.onBackTap,
    this.actions,
    this.backgroundColor,
    this.height = 60,
  }) : _type = _AppBarType.simple,
       brandLabel = null,
       topSubtitle = null,
       showBell = false,
       hasUnread = false,
       unreadCount = null,
       onBellTap = null,
       badgeText = null,
       actionText = null,
       onActionTap = null;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      color: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      borderRadius: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: _buildBody(context),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (_type) {
      case _AppBarType.dashboard:
        return AppHeader(
          brandLabel: brandLabel,
          topSubtitle: topSubtitle,
          title: title,
          titleFontSize: titleFontSize,
          showBackButton: showBackButton,
          onBackTap: onBackTap,
          showBell: showBell,
          hasUnread: hasUnread,
          unreadCount: unreadCount,
          onBellTap: onBellTap,
        );

      case _AppBarType.onboarding:
        final scheme = Theme.of(context).colorScheme;
        return Row(
          children: [
            AppText(
              brandLabel ?? AppStrings.appName,
              style: AppTextStyles.labelLg,
              color: scheme.primary,
              letterSpacing: 1.0,
            ),
            if (badgeText != null && badgeText!.isNotEmpty) ...[
              AppSpacing.w8,
              AppBadge(
                text: badgeText!,
                backgroundColor: scheme.surfaceContainerHigh,
                textColor: scheme.onSurfaceVariant,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
              ),
            ],

            const Spacer(),
            if (actionText != null && actionText!.isNotEmpty)
              AppTextButton(
                text: actionText!,
                color: scheme.onSurface,
                onPressed: onActionTap,
              ),
          ],
        );

      case _AppBarType.simple:
        final scheme = Theme.of(context).colorScheme;
        return Row(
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
              child: AppText(
                title,
                style: AppTextStyles.titleLg,
                fontSize: titleFontSize,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            ...?actions,
          ],
        );
    }
  }
}
