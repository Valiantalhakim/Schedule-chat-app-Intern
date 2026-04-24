class AddGuestMember {
  const AddGuestMember({
    required this.name,
    required this.phoneNumber,
    this.initials,
    this.avatarUrl,
  });

  final String name;
  final String phoneNumber;
  final String? initials;
  final String? avatarUrl;
}
