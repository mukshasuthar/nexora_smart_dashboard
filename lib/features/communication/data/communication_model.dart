class NotificationItem {
  final String title;
  final String subtitle;
  final String timeAgo;
  final String svgIcon;
  final NotificationType type;

  const NotificationItem({
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.svgIcon,
    required this.type,
  });
}

enum NotificationType { calendar, weather, finance, transport }

class EmailMessage {
  final String sender;
  final String subject;
  final String preview;
  final String time;
  final bool isUnread;
  final bool isPriority;
  final bool isBlueDot;

  const EmailMessage({
    required this.sender,
    required this.subject,
    required this.preview,
    required this.time,
    this.isUnread = false,
    this.isPriority = false,
    this.isBlueDot = false,
  });

  EmailMessage markAsRead() {
    return EmailMessage(
      sender: sender,
      subject: subject,
      preview: preview,
      time: time,
      isUnread: false,
      isPriority: isPriority,
      isBlueDot: isBlueDot,
    );
  }
}

class TimelineEvent {
  final String title;
  final String subtitle;
  final String time;
  final String svgIcon;
  final bool isWarning;

  const TimelineEvent({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.svgIcon,
    this.isWarning = false,
  });
}

class ChatMessage {
  final String text;
  final String time;
  final bool isMe;

  const ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
  });
}
