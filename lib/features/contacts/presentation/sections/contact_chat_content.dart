import 'package:flutter/material.dart';

import '../../data/contact_chat_mock_data.dart';
import '../../domain/contact_chat_message.dart';
import '../contact_metrics.dart';
import '../widgets/contact_chat_header.dart';
import '../widgets/contact_day_chip.dart';
import 'contact_chat_timeline_section.dart';
import 'contact_message_composer_section.dart';

class ContactChatContent extends StatelessWidget {
  const ContactChatContent({
    super.key,
    required this.isSearching,
    required this.searchController,
    required this.onSearchTap,
    required this.onClearSearch,
    required this.messages,
    required this.messageController,
    required this.onSendMessage,
    required this.onMicTap,
    required this.isListening,
    required this.bottomInset,
  });

  final bool isSearching;
  final TextEditingController searchController;
  final VoidCallback onSearchTap;
  final VoidCallback onClearSearch;
  final List<ContactChatMessage> messages;
  final TextEditingController messageController;
  final VoidCallback onSendMessage;
  final VoidCallback onMicTap;
  final bool isListening;
  final double bottomInset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ContactMetrics.screenPaddingHorizontal,
        ContactMetrics.screenPaddingTop,
        ContactMetrics.screenPaddingHorizontal,
        bottomInset > 0 ? ContactMetrics.contentGap : ContactMetrics.screenPaddingBottom,
      ),
      child: Column(
        children: [
          ContactChatHeader(
            title: ContactChatMockData.title,
            isSearching: isSearching,
            searchController: searchController,
            onSearchTap: onSearchTap,
            onClearSearch: onClearSearch,
          ),
          const SizedBox(height: ContactMetrics.sectionGap),
          const ContactDayChip(label: ContactChatMockData.dayLabel),
          const SizedBox(height: ContactMetrics.sectionGap),
          Expanded(
            child: ContactChatTimelineSection(
              messages: messages,
            ),
          ),
          const SizedBox(height: ContactMetrics.contentGap),
          ContactMessageComposerSection(
            controller: messageController,
            onSend: onSendMessage,
            onMicTap: onMicTap,
            isListening: isListening,
          ),
        ],
      ),
    );
  }
}
