import 'package:flutter_contacts/flutter_contacts.dart';

import '../domain/add_guest_contact.dart';

class AddGuestContactsService {
  const AddGuestContactsService();

  Future<PermissionStatus> checkPermission() {
    return FlutterContacts.permissions.check(PermissionType.read);
  }

  Future<PermissionStatus> requestPermission() {
    return FlutterContacts.permissions.request(PermissionType.read);
  }

  Future<void> openSettings() {
    return FlutterContacts.permissions.openSettings();
  }

  Future<List<AddGuestContact>> getContacts() async {
    final contacts = await FlutterContacts.getAll(
      properties: {
        ContactProperty.name,
        ContactProperty.phone,
        ContactProperty.photoThumbnail,
      },
    );

    final mappedContacts = contacts
        .where(
          (contact) =>
              (contact.displayName ?? '').trim().isNotEmpty &&
              contact.phones.isNotEmpty,
        )
        .map(_mapContact)
        .toList();

    mappedContacts.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );

    return mappedContacts;
  }

  AddGuestContact _mapContact(Contact contact) {
    final primaryPhone = contact.phones.first.number.trim();
    final displayName = (contact.displayName ?? '').trim();
    final contactId =
        contact.id ?? '$displayName-${primaryPhone.replaceAll(' ', '')}';

    return AddGuestContact(
      id: contactId,
      name: displayName,
      phoneNumber: primaryPhone,
      initials: _buildInitials(displayName),
      avatarUrl: null,
    );
  }

  String _buildInitials(String name) {
    final parts = name
        .split(' ')
        .where((part) => part.trim().isNotEmpty)
        .take(2)
        .toList();

    if (parts.isEmpty) {
      return '';
    }

    return parts.map((part) => part[0].toUpperCase()).join();
  }
}
