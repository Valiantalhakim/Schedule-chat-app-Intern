import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import '../data/contact_chat_mock_data.dart';
import '../domain/contact_chat_message.dart';
import 'controllers/contact_speech_controller.dart';
import '../../../shared/widgets/app_bottom_nav_bar.dart';
import 'contact_metrics.dart';
import 'sections/contact_chat_content.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late final TextEditingController _searchController;
  late final TextEditingController _messageController;
  late final ContactSpeechController _speechController;
  List<ContactChatMessage> _messages = List<ContactChatMessage>.from(
    ContactChatMockData.messages,
  );
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController()
      ..addListener(() {
        setState(() {});
      });
    _messageController = TextEditingController();
    _speechController = ContactSpeechController()
      ..addListener(_handleSpeechStateChanged);
  }

  @override
  void dispose() {
    _speechController
      ..removeListener(_handleSpeechStateChanged)
      ..dispose();
    _searchController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _handleSpeechStateChanged() {
    if (!mounted) {
      return;
    }

    final errorMessage = _speechController.errorMessage;
    if (errorMessage != null && errorMessage.isNotEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(errorMessage)),
        );
      _speechController.clearError();
    }

    setState(() {});
  }

  void _toggleSearch() {
    setState(() {
      if (_isSearching) {
        _searchController.clear();
      }
      _isSearching = !_isSearching;
    });
  }

  Future<void> _toggleSpeechListening() {
    return _speechController.toggleListening(_messageController);
  }

  void _clearSearch() {
    _searchController.clear();
  }

  Future<void> _sendMessage() async {
    if (_speechController.isListening) {
      await _speechController.stopListening();
    }

    final text = _messageController.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _messages = [
        ..._messages,
        ContactChatMessage(
          message: text,
          timeLabel: _formatTime(DateTime.now()),
          isOutgoing: true,
        ),
      ];
      _messageController.clear();
    });
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundAlt,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: keyboardInset > 0
                      ? keyboardInset
                      : ContactMetrics.bottomNavReservedHeight,
                ),
                child: ContactChatContent(
                  isSearching: _isSearching,
                  searchController: _searchController,
                  onSearchTap: _toggleSearch,
                  onClearSearch: _clearSearch,
                  messages: _messages,
                  messageController: _messageController,
                  onSendMessage: () {
                    _sendMessage();
                  },
                  onMicTap: () {
                    _toggleSpeechListening();
                  },
                  isListening: _speechController.isListening,
                  bottomInset: keyboardInset,
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNavBar(
                activeItem: AppBottomNavItem.chats,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
