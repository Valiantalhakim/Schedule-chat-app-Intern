import 'package:flutter_contacts/flutter_contacts.dart';

import '../../domain/add_guest_contact.dart';
import '../../data/add_guest_contacts_service.dart';
import 'state.dart';

class AddGuestContactsLogic {
  const AddGuestContactsLogic({
    AddGuestContactsService contactsService = const AddGuestContactsService(),
  }) : _contactsService = contactsService;

  final AddGuestContactsService _contactsService;

  Future<AddGuestContactsState> loadContacts(
    AddGuestContactsState currentState,
  ) async {
    try {
      var status = await _contactsService.checkPermission();
      if (status != PermissionStatus.granted) {
        status = await _contactsService.requestPermission();
      }

      if (status != PermissionStatus.granted) {
        return currentState.copyWith(
          permissionStatus: status,
          isLoading: false,
        );
      }

      final contacts = await _contactsService.getContacts();
      return currentState.copyWith(
        permissionStatus: status,
        contacts: contacts,
        errorMessage: null,
        isLoading: false,
      );
    } catch (_) {
      return currentState.copyWith(
        errorMessage: 'Failed to load contacts.',
        isLoading: false,
      );
    }
  }

  Future<void> openSettings() {
    return _contactsService.openSettings();
  }

  AddGuestContactsState updateSearchQuery(
    AddGuestContactsState currentState,
    String query,
  ) {
    return currentState.copyWith(searchQuery: query);
  }

  AddGuestContactsState toggleContact(
    AddGuestContactsState currentState,
    AddGuestContact contact,
  ) {
    return currentState.copyWith(
      contacts: currentState.contacts
          .map(
            (item) => item.id == contact.id
                ? item.copyWith(isSelected: !item.isSelected)
                : item,
          )
          .toList(),
    );
  }

  List<AddGuestContact> selectedContacts(AddGuestContactsState state) {
    return state.contacts.where((contact) => contact.isSelected).toList();
  }

  String confirmButtonLabel(
    AddGuestContactsState state, {
    required String prefix,
  }) {
    return '$prefix (${selectedContacts(state).length})';
  }

  Map<String, List<AddGuestContact>> groupContacts(
    AddGuestContactsState state,
  ) {
    final query = state.searchQuery.trim().toLowerCase();
    final filtered = query.isEmpty
        ? state.contacts
        : state.contacts.where((contact) {
            final haystack =
                '${contact.name} ${contact.phoneNumber}'.toLowerCase();
            return haystack.contains(query);
          }).toList();

    final Map<String, List<AddGuestContact>> grouped = {};
    for (final contact in filtered) {
      final letter = contact.name.substring(0, 1).toUpperCase();
      grouped.putIfAbsent(letter, () => []).add(contact);
    }
    return grouped;
  }
}
