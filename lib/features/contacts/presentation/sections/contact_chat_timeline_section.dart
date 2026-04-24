import 'package:flutter/material.dart';

import '../../../chat_ai/presentation/widgets/ai_assistant_bubble.dart';
import '../../../chat_ai/presentation/widgets/ai_task_execution_bubble.dart';
import '../../domain/contact_chat_message.dart';
import '../contact_metrics.dart';
import '../widgets/contact_permissions_card.dart';
import '../widgets/contact_received_bubble.dart';
import '../widgets/contact_sent_bubble.dart';

class ContactChatTimelineSection extends StatelessWidget {
  const ContactChatTimelineSection({
    super.key,
    required this.messages,
  });

  final List<ContactChatMessage> messages;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ..._buildMessageWidgets(),
        const SizedBox(height: ContactMetrics.timeGap),
        const ContactPermissionsCard(),
        const SizedBox(height: ContactMetrics.contentGap),
      ],
    );
  }

  List<Widget> _buildMessageWidgets() {
    final widgets = <Widget>[];
    for (var index = 0; index < messages.length; index++) {
      final message = messages[index];
      widgets.add(
        message.type == ContactChatMessageType.aiAssistant
            ? AiAssistantBubble(
                message: message.message,
                timeLabel: message.timeLabel,
                linkLabel: message.linkLabel,
                maxWidth: 270,
              )
            : message.type == ContactChatMessageType.aiTaskExecution
                ? AiTaskExecutionBubble(
                    message: message.message,
                    taskTitle: message.taskTitle ?? '',
                    taskDateLabel: message.taskDateLabel ?? '',
                    taskTimeLabel: message.taskTimeLabel ?? '',
                    timeLabel: message.timeLabel,
                  )
                : message.isOutgoing
                ? ContactReceivedBubble(
                    message: message.message,
                    timeLabel: message.timeLabel,
                  )
                : ContactSentBubble(
                    message: message.message,
                    linkLabel: message.linkLabel,
                    timeLabel: message.timeLabel,
                  ),
      );

      if (index != messages.length - 1) {
        widgets.add(const SizedBox(height: ContactMetrics.timeGap));
      }
    }
    return widgets;
  }
}
