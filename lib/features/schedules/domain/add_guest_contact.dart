class AddGuestContact {
  const AddGuestContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.initials,
    this.avatarUrl,
    this.isSelected = false,
  });

  final String id;
  final String name;
  final String phoneNumber;
  final String? initials;
  final String? avatarUrl;
  final bool isSelected;

  AddGuestContact copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? initials,
    String? avatarUrl,
    bool? isSelected,
  }) {
    return AddGuestContact(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      initials: initials ?? this.initials,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
