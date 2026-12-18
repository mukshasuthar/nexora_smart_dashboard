import 'dart:async';

import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/core/utils/phone_helper.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/features/communication/presentation/widgets/chat_bubble.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  final String contactSubtitle;
  final String contactPhone;
  final List<ChatMessage>? initialMessages;
  final List<String>? quickReplies;
  final String? autoReplyText;

  const ChatScreen({
    super.key,
    required this.contactName,
    required this.contactSubtitle,
    this.contactPhone = '+1 (415) 555-0192',
    this.initialMessages,
    this.quickReplies,
    this.autoReplyText,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _initializedMessages = false;
  Timer? _replyTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedMessages) return;
    _initializedMessages = true;
    final t = AppLocalizations.of(context);
    _messages.addAll(
      widget.initialMessages ??
          [
            ChatMessage(text: t.chatDriverGreeting, time: '08:40', isMe: false),
            ChatMessage(text: t.chatUserReply, time: '08:41', isMe: true),
          ],
    );
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _inputController.dispose();
    _inputFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(
    String rawText,
    String autoReplyText, {
    bool keepKeyboardOpen = false,
  }) {
    final text = rawText.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      _messages.add(ChatMessage(text: text, time: timeStr, isMe: true));
    });
    _inputController.clear();
    if (keepKeyboardOpen) {
      _inputFocusNode.requestFocus();
    }
    _scrollToBottom();

    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          ChatMessage(text: autoReplyText, time: timeStr, isMe: false),
        );
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final quickReplies =
        widget.quickReplies ??
        [t.quickReplyPickup, t.quickReplyWait, t.quickReplyThanks];
    final autoReply = widget.autoReplyText ?? t.driverAutoReply;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: context.hideKeyboard,
      child: Scaffold(
        appBar: CustomAppBar.simple(
          title: widget.contactName,
          actions: [
            AppBadge(
              text: t.onlineLabel,
              showDot: true,
              backgroundColor: AppColors.successBg(context),
              textColor: AppColors.successFg(context),
            ),
            AppSpacing.w8,
            AppButton.icon(
              key: const Key('chat_call_btn'),
              svgIcon: AppIcons.phone,
              size: 38,
              iconSize: 17,
              backgroundColor: scheme.primaryContainer,
              foregroundColor: scheme.onPrimaryContainer,
              onPressed: () => PhoneHelper.openDialPad(
                context,
                phoneNumber: widget.contactPhone,
                contactName: widget.contactName,
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AppText(
                    widget.contactSubtitle,
                    style: AppTextStyles.bodySm,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  controller: _scrollController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: AppSpacing.pagePadding,
                  itemCount: _messages.length,
                  separatorBuilder: (_, _) => AppSpacing.h12,
                  itemBuilder: (context, index) {
                    return ChatBubble(message: _messages[index]);
                  },
                ),
              ),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                  itemCount: quickReplies.length,
                  separatorBuilder: (_, _) => AppSpacing.w8,
                  itemBuilder: (context, index) {
                    final reply = quickReplies[index];
                    return AppBadge(
                      text: reply,
                      borderColor: scheme.outlineVariant,
                      onTap: () => _sendMessage(reply, autoReply),
                    );
                  },
                ),
              ),
              AppSpacing.h12,
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: AppContainer(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        color: scheme.surfaceContainer,
                        borderColor: scheme.outlineVariant,
                        borderRadius: AppConstants.radiusFull,
                        child: TextField(
                          controller: _inputController,
                          focusNode: _inputFocusNode,
                          textInputAction: TextInputAction.send,
                          style: AppTextStyles.bodyMd.copyWith(
                            color: scheme.onSurface,
                          ),
                          decoration: InputDecoration(
                            hintText: t.typeMessageHint,
                            hintStyle: AppTextStyles.bodyMd.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                            border: InputBorder.none,
                          ),
                          onTapOutside: (_) {},
                          onSubmitted: (value) => _sendMessage(
                            value,
                            autoReply,
                            keepKeyboardOpen: true,
                          ),
                        ),
                      ),
                    ),
                    AppSpacing.w8,
                    ExcludeFocus(
                      child: AppButton.icon(
                        key: const Key('chat_send_btn'),
                        icon: Icons.send_rounded,
                        size: 46,
                        iconSize: 20,
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.onPrimaryContainer,
                        onPressed: () => _sendMessage(
                          _inputController.text,
                          autoReply,
                          keepKeyboardOpen: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
