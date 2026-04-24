import '../domain/add_guest_contact.dart';

class AddGuestContactsMockData {
  const AddGuestContactsMockData._();

  static const String pageTitle = 'Select Contacts';
  static const String searchHint = 'Search by name or number';
  static const String confirmSelectionPrefix = 'Confirm Selection';

  static const Map<String, List<AddGuestContact>> groupedContacts = {
    'A': [
      AddGuestContact(
        id: 'aaron-mitchell',
        name: 'Aaron Mitchell',
        phoneNumber: '(555) 012-3456',
        avatarUrl: 'local-avatar-aaron',
        isSelected: true,
      ),
      AddGuestContact(
        id: 'alice-dubois',
        name: 'Alice Dubois',
        phoneNumber: '(555) 012-7890',
        initials: 'AD',
      ),
    ],
    'B': [
      AddGuestContact(
        id: 'bethany-ross',
        name: 'Bethany Ross',
        phoneNumber: '(555) 987-6543',
        avatarUrl: 'local-avatar-bethany',
        isSelected: true,
      ),
    ],
    'C': [
      AddGuestContact(
        id: 'chris-logan',
        name: 'Chris Logan',
        phoneNumber: '(555) 456-1234',
        initials: 'CL',
      ),
      AddGuestContact(
        id: 'clara-vance',
        name: 'Clara Vance',
        phoneNumber: '(555) 321-6547',
        avatarUrl: 'local-avatar-clara',
      ),
    ],
  };

  static List<AddGuestContact> get contacts =>
      groupedContacts.values.expand((items) => items).toList(growable: false);
}
