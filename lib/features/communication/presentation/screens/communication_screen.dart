import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/screens/chat_screen.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/widgets/email_summary.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class CommunicationScreen extends StatefulWidget {
  final DashboardModel data;
  final List<EmailMessage>? emails;
  final ValueChanged<List<EmailMessage>>? onEmailsUpdated;

  const CommunicationScreen({
    super.key,
    required this.data,
    this.emails,
    this.onEmailsUpdated,
  });

  @override
  State<CommunicationScreen> createState() => _CommunicationScreenState();
}

class _CommunicationScreenState extends State<CommunicationScreen> {
  int _selectedFilter = 0;
  late List<EmailMessage> _emails;

  @override
  void initState() {
    super.initState();
    _emails = List<EmailMessage>.from(widget.emails ?? widget.data.emails);
  }

  void _openEmail(int index) {
    final email = _emails[index];
    if (email.isUnread) {
      setState(() {
        _emails[index] = email.markAsRead();
      });
      widget.onEmailsUpdated?.call(List<EmailMessage>.from(_emails));
    }

    final scheme = Theme.of(context).colorScheme;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: scheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppText(
                      email.sender,
                      style: AppTextStyles.titleLg,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  AppSpacing.w8,
                  AppText(
                    email.time,
                    style: AppTextStyles.monoSm,
                    useTabularNums: true,
                  ),
                ],
              ),
              AppSpacing.h8,
              AppText(email.subject, style: AppTextStyles.headlineSm),
              AppSpacing.h12,
              AppText(
                email.preview,
                style: AppTextStyles.bodyMd,
                color: scheme.onSurfaceVariant,
              ),
              AppSpacing.h20,
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: AppLocalizations.of(sheetContext).closeLabel,
                      isOutlined: true,
                      onPressed: () => Navigator.pop(sheetContext),
                    ),
                  ),
                  AppSpacing.w12,
                  Expanded(
                    child: AppButton(
                      text: AppLocalizations.of(sheetContext).replyLabel,
                      onPressed: () {
                        final sheetL10n = AppLocalizations.of(sheetContext);
                        Navigator.pop(sheetContext);
                        context.pushScreen(
                          ChatScreen(
                            contactName: email.sender,
                            contactSubtitle: email.subject,
                            quickReplies: [
                              sheetL10n.emailReplyReceived,
                              sheetL10n.emailReplyReview,
                              sheetL10n.emailReplyDiscuss,
                            ],
                            autoReplyText: sheetL10n.emailAutoReply,
                            initialMessages: [
                              ChatMessage(
                                text: email.preview,
                                time: email.time,
                                isMe: false,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final data = widget.data;
    final unreadCount = _emails.where((e) => e.isUnread).length;
    final priorityCount = _emails.where((e) => e.isPriority).length;
    final alertsCount = data.notifications.length;
    final displayedEmails =
        _selectedFilter == 1 ? _emails.where((e) => e.isUnread).toList() : _emails;

    return Scaffold(
      appBar: CustomAppBar(
        topSubtitle: t.unreadPrioritySummary(unreadCount, priorityCount),
        title: t.communicationTitle,
        showBackButton: true,
        showBell: false,
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _statBox(
                    label: t.unreadLabel,
                    value: '$unreadCount',
                    valueColor: scheme.primary,
                  ),
                ),
                AppSpacing.w12,
                Expanded(
                  child: _statBox(
                    label: t.priorityLabel,
                    value: '$priorityCount',
                    valueColor: scheme.secondary,
                  ),
                ),
                AppSpacing.w12,
                Expanded(
                  child: _statBox(
                    label: t.alertsLabel,
                    value: '$alertsCount',
                    valueColor: scheme.onSurface,
                  ),
                ),
              ],
            ),
            AppSpacing.h16,
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                AppBadge(
                  text: t.filterAll,
                  isSelected: _selectedFilter == 0,
                  onTap: () => setState(() => _selectedFilter = 0),
                ),
                AppBadge(
                  text: t.filterUnreadCount(unreadCount),
                  isSelected: _selectedFilter == 1,
                  onTap: () => setState(() => _selectedFilter = 1),
                ),
                AppBadge(
                  text: t.filterTimeline,
                  isSelected: _selectedFilter == 2,
                  onTap: () => setState(() => _selectedFilter = 2),
                ),
              ],
            ),
            if (_selectedFilter != 2) ...[
              AppSpacing.h20,
              SectionHeader(
                title: t.inboxMessages,
                actionText: t.updatedAgo,
              ),
              AppSpacing.h12,
              if (displayedEmails.isEmpty)
                AppCard(
                  width: double.infinity,
                  child: AppText(
                    t.allCaughtUp,
                    style: AppTextStyles.bodyMd,
                    color: scheme.onSurfaceVariant,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ...List.generate(displayedEmails.length, (index) {
                  final email = displayedEmails[index];
                  final realIndex = _emails.indexOf(email);
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == displayedEmails.length - 1
                          ? 0
                          : AppSpacing.md,
                    ),
                    child: EmailSummary(
                      email: email,
                      onTap: () => _openEmail(realIndex),
                    ),
                  );
                }),
            ],
            AppSpacing.h20,
            SectionHeader(
              title: t.activityTimeline,
              actionText: t.todayLabel,
              actionColor: scheme.secondary,
            ),
            AppSpacing.h12,
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              child: Column(
                children: List.generate(data.timeline.length, (index) {
                  final event = data.timeline[index];
                  final isLast = index == data.timeline.length - 1;
                  return AppListTile(
                    title: event.title,
                    subtitle: event.subtitle,
                    leadingSvg: event.svgIcon,
                    leadingBgColor: event.isWarning
                        ? AppColors.warningBg(context)
                        : scheme.primary.withValues(alpha: 0.14),
                    leadingIconColor: event.isWarning
                        ? AppColors.warningFg(context)
                        : scheme.primary,
                    trailingText: event.time,
                    showTimelineLine: !isLast,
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

  Widget _statBox({
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return AppCard(
      padding: AppSpacing.cardPaddingSm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            label,
            style: AppTextStyles.bodySm,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.h8,
          AppText(
            value,
            style: AppTextStyles.headlineMd,
            color: valueColor,
            useTabularNums: true,
          ),
        ],
      ),
    );
  }
}
