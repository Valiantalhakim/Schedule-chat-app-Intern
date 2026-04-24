import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../shared/widgets/app_bottom_nav_bar.dart';
import '../../data/add_guest_mock_data.dart';
import '../../domain/add_guest_contact.dart';
import '../../domain/add_guest_member.dart';
import 'sections/add_guest_content.dart';

class AddGuestPage extends StatefulWidget {
  const AddGuestPage({super.key});

  @override
  State<AddGuestPage> createState() => _AddGuestPageState();
}

class _AddGuestPageState extends State<AddGuestPage> {
  late List<AddGuestMember> _members;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _members = List<AddGuestMember>.from(AddGuestMockData.members);
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _openContactsPicker() async {
    final result = await Navigator.of(context).pushNamed(
      AppRouter.addGuestContactsRoute,
    );

    if (result is! List<AddGuestContact>) {
      return;
    }

    setState(() {
      _members = result
          .map(
            (contact) => AddGuestMember(
              name: contact.name,
              phoneNumber: contact.phoneNumber,
              initials: contact.initials,
              avatarUrl: contact.avatarUrl,
            ),
          )
          .toList();
    });
  }

  void _goBackToHome() {
    Navigator.of(context).pushReplacementNamed(AppRouter.homeRoute);
  }

  void _goToContactsChat() {
    Navigator.of(context).pushReplacementNamed(AppRouter.contactsRoute);
  }

  void _removeMember(AddGuestMember member) {
    setState(() {
      _members = _members
          .where(
            (item) =>
                item.name != member.name ||
                item.phoneNumber != member.phoneNumber,
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundAlt,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: AddGuestContent(
                members: _members,
                phoneController: _phoneController,
                onBack: _goBackToHome,
                onOpenContacts: _openContactsPicker,
                onDone: _goToContactsChat,
                onRemoveMember: _removeMember,
              ),
            ),
            const AppBottomNavBar(
              activeItem: AppBottomNavItem.chats,
            ),
          ],
        ),
      ),
    );
  }
}
