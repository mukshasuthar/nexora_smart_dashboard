import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isMe = message.isMe;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.76,
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            AppContainer(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              color: isMe ? scheme.primaryContainer : scheme.surfaceContainer,
              borderColor: isMe ? null : scheme.outlineVariant,
              borderRadius: AppConstants.radiusLg,
              child: AppText(
                message.text,
                style: AppTextStyles.bodyMd,
                color: isMe ? scheme.onPrimaryContainer : scheme.onSurface,
              ),
            ),
            AppSpacing.h4,
            AppText(
              message.time,
              style: AppTextStyles.monoSm,
              useTabularNums: true,
            ),
          ],
        ),
      ),
    );
  }
}
