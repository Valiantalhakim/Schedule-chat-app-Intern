enum ContactChatMessageType {
  aiAssistant,
  aiTaskExecution,
  participant,
}

class ContactChatMessage {
  const ContactChatMessage({
    required this.message,
    required this.timeLabel,
    this.linkLabel,
    this.isOutgoing = false,
    this.type = ContactChatMessageType.participant,
    this.taskTitle,
    this.taskDateLabel,
    this.taskTimeLabel,
  });

  final String message;
  final String timeLabel;
  final String? linkLabel;
  final bool isOutgoing;
  final ContactChatMessageType type;
  final String? taskTitle;
  final String? taskDateLabel;
  final String? taskTimeLabel;

  ContactChatMessage copyWith({
    String? message,
    String? timeLabel,
    String? linkLabel,
    bool? isOutgoing,
    ContactChatMessageType? type,
    String? taskTitle,
    String? taskDateLabel,
    String? taskTimeLabel,
  }) {
    return ContactChatMessage(
      message: message ?? this.message,
      timeLabel: timeLabel ?? this.timeLabel,
      linkLabel: linkLabel ?? this.linkLabel,
      isOutgoing: isOutgoing ?? this.isOutgoing,
      type: type ?? this.type,
      taskTitle: taskTitle ?? this.taskTitle,
      taskDateLabel: taskDateLabel ?? this.taskDateLabel,
      taskTimeLabel: taskTimeLabel ?? this.taskTimeLabel,
    );
  }
}
