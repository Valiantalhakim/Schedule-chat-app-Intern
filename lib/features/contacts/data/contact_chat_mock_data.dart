import '../domain/contact_chat_message.dart';
import '../domain/contact_permission_item.dart';

class ContactChatMockData {
  const ContactChatMockData._();

  static const String title = 'Meet up in LA';
  static const String dayLabel = 'TODAY';
  static const String composerHint = 'Reply to everyone...';

  static const ContactChatMessage assistantMessage = ContactChatMessage(
    message:
        "Hello everyone! I'm your scheduling assistant. I've initiated the setup for the **Project Kickoff** meeting. Please use the link below to sync your availability if you haven't yet.",
    timeLabel: '10:05 AM',
    linkLabel: 'sync.conierge.ai/project-kickoff',
    type: ContactChatMessageType.aiAssistant,
  );

  static const ContactChatMessage aiSuggestionMessage = ContactChatMessage(
    message:
        "Hey everyone! I've analyzed your calendars and it looks like either Tuesday at 2 PM or Wednesday at 10:30 AM would work best for the whole group. What do you all think?",
    timeLabel: '10:06 AM',
    type: ContactChatMessageType.aiAssistant,
  );

  static const ContactChatMessage aiTaskExecutionMessage = ContactChatMessage(
    message:
        "Perfect! Tuesday at 2:00 PM it is. I'm finalizing the invite and adding it to everyone's calendars now.",
    timeLabel: '10:08 AM',
    type: ContactChatMessageType.aiTaskExecution,
    taskTitle: 'Project Kickoff',
    taskDateLabel: 'Tuesday, Oct 14',
    taskTimeLabel: '2:00 PM - 3:00 PM',
  );

  static const ContactChatMessage guestMessage = ContactChatMessage(
    message: 'Just synced my Outlook. Looking forward to this!',
    timeLabel: '10:07 AM',
    isOutgoing: true,
  );

  static const List<ContactChatMessage> messages = [
    assistantMessage,
    aiSuggestionMessage,
    aiTaskExecutionMessage,
    guestMessage,
  ];

  static const List<ContactPermissionItem> permissionItems = [
    ContactPermissionItem(
      label: 'David K.',
      status: 'Google Calendar',
      statusType: ContactPermissionStatusType.granted,
    ),
    ContactPermissionItem(
      label: 'Elena R.',
      status: 'Outlook',
      statusType: ContactPermissionStatusType.granted,
    ),
    ContactPermissionItem(
      label: 'Marcus T.',
      status: 'Pending',
      statusType: ContactPermissionStatusType.pending,
    ),
  ];
}
