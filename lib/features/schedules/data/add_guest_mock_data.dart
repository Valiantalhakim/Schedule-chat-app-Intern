import '../domain/add_guest_member.dart';

class AddGuestMockData {
  const AddGuestMockData._();

  static const String topBarTitle = 'Invite Guests';
  static const String topBarAction = 'Done';
  static const String pageTitle = 'Send an invite';
  static const String pageDescription =
      'Share the link with your contacts to automatically find the best meeting time.';
  static const String phoneLabel = 'PHONE NUMBER';
  static const String groupTitle = 'Added to Group';
  static const String invitePhoneHint = '+1 (555) 000-0000';

  static const List<AddGuestMember> members = [
    AddGuestMember(
      name: 'Sarah Jenkins',
      phoneNumber: '+1 (202) 555-0143',
      avatarUrl: 'local-avatar-1',
    ),
    AddGuestMember(
      name: 'Marcus Thorne',
      phoneNumber: '+1 (202) 555-0198',
      avatarUrl: 'local-avatar-2',
    ),
    AddGuestMember(
      name: 'Elena Lopez',
      phoneNumber: '+1 (202) 555-0122',
      initials: 'EL',
    ),
  ];

  static int get memberCount => members.length;

  static String get memberCountLabel => '$memberCount members';
}
