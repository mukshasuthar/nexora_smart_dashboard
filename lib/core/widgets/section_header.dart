import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text_button.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionTap;
  final Color? actionColor;
  final EdgeInsetsGeometry? padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onActionTap,
    this.actionColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: AppText(
              title,
              style: AppTextStyles.headlineSm,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (actionText != null && actionText!.isNotEmpty)
            onActionTap != null
                ? AppTextButton(
                    text: actionText!,
                    onPressed: onActionTap,
                    color: actionColor ?? scheme.secondary,
                  )
                : AppText(
                    actionText!,
                    style: AppTextStyles.labelMd,
                    color: actionColor ?? scheme.onSurfaceVariant,
                  ),
        ],
      ),
    );
  }
}
