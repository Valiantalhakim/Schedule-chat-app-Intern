enum ContactPermissionStatusType {
  granted,
  pending,
}

class ContactPermissionItem {
  const ContactPermissionItem({
    required this.label,
    required this.status,
    required this.statusType,
  });

  final String label;
  final String status;
  final ContactPermissionStatusType statusType;
}
