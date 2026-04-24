import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../domain/add_guest_contact.dart';
import '../add_guest_colors.dart';
import '../add_guest_metrics.dart';
import '../add_guest_text_styles.dart';
import 'logic.dart';
import 'state.dart';
import 'widgets/add_guest_contacts_confirm_button.dart';
import 'widgets/add_guest_contacts_list.dart';
import 'widgets/add_guest_contacts_search_bar.dart';

class AddGuestContactsPage extends StatefulWidget {
  const AddGuestContactsPage({super.key});

  @override
  State<AddGuestContactsPage> createState() => _AddGuestContactsPageState();
}

class _AddGuestContactsPageState extends State<AddGuestContactsPage> {
  static const String _pageTitle = 'Select Contacts';
  static const String _confirmSelectionPrefix = 'Confirm Selection';

  final AddGuestContactsLogic _logic = const AddGuestContactsLogic();
  late final TextEditingController _searchController;
  AddGuestContactsState _state = const AddGuestContactsState();

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _state = _logic.updateSearchQuery(_state, value);
    });
  }

  Future<void> _loadContacts() async {
    setState(() {
      _state = _state.copyWith(
        isLoading: true,
        errorMessage: null,
      );
    });

    final nextState = await _logic.loadContacts(_state);
    if (!mounted) {
      return;
    }

    setState(() {
      _state = nextState;
    });
  }

  Future<void> _openPermissionSettings() async {
    await _logic.openSettings();
    if (!mounted) {
      return;
    }
    await _loadContacts();
  }

  void _toggleContact(AddGuestContact contact) {
    setState(() {
      _state = _logic.toggleContact(_state, contact);
    });
  }

  void _confirmSelection() {
    Navigator.of(context).pop(_logic.selectedContacts(_state));
  }

  Widget _buildBody() {
    if (_state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: AddGuestColors.accent,
        ),
      );
    }

    if (_state.permissionStatus != PermissionStatus.granted) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AddGuestMetrics.sectionGap),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Contacts permission is required to continue.',
                style: AddGuestTextStyles.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AddGuestMetrics.contentGap),
              TextButton(
                onPressed: _loadContacts,
                child: const Text('Try Again'),
              ),
              TextButton(
                onPressed: _openPermissionSettings,
                child: const Text('Open Settings'),
              ),
            ],
          ),
        ),
      );
    }

    if (_state.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AddGuestMetrics.sectionGap),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _state.errorMessage!,
                style: AddGuestTextStyles.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AddGuestMetrics.contentGap),
              TextButton(
                onPressed: _loadContacts,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_state.contacts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AddGuestMetrics.sectionGap),
          child: Text(
            'No contacts with phone numbers were found on this device.',
            style: AddGuestTextStyles.body,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AddGuestMetrics.screenPaddingHorizontal,
            AddGuestMetrics.screenPaddingTop,
            AddGuestMetrics.screenPaddingHorizontal,
            0,
          ),
          child: AddGuestContactsSearchBar(
            controller: _searchController,
            onChanged: _onSearchChanged,
          ),
        ),
        const SizedBox(height: AddGuestMetrics.sectionGap),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AddGuestMetrics.screenPaddingHorizontal,
            ),
            child: AddGuestContactsList(
              groupedContacts: _logic.groupContacts(_state),
              onContactTap: _toggleContact,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AddGuestMetrics.screenPaddingHorizontal,
            AddGuestMetrics.contentGap,
            AddGuestMetrics.screenPaddingHorizontal,
            AddGuestMetrics.screenPaddingBottom,
          ),
          child: AddGuestContactsConfirmButton(
            label: _logic.confirmButtonLabel(
              _state,
              prefix: _confirmSelectionPrefix,
            ),
            onTap: _confirmSelection,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundAlt,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AddGuestMetrics.screenPaddingHorizontal,
                AddGuestMetrics.screenPaddingTop,
                AddGuestMetrics.screenPaddingHorizontal,
                AddGuestMetrics.contentGap,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: AddGuestMetrics.topBarBackIconSize,
                      color: AddGuestColors.accent,
                    ),
                  ),
                  const SizedBox(width: AddGuestMetrics.inlineGap),
                  Expanded(
                    child: Text(
                      _pageTitle,
                      style: AddGuestTextStyles.topBarTitle,
                    ),
                  ),
                  const Icon(
                    Icons.more_vert_rounded,
                    color: AddGuestColors.accent,
                  ),
                ],
              ),
            ),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }
}
