import 'package:flutter_contacts/flutter_contacts.dart';

import '../../domain/add_guest_contact.dart';

class AddGuestContactsState {
  const AddGuestContactsState({
    this.contacts = const [],
    this.isLoading = true,
    this.permissionStatus,
    this.errorMessage,
    this.searchQuery = '',
  });

  static const Object _sentinel = Object();

  final List<AddGuestContact> contacts;
  final bool isLoading;
  final PermissionStatus? permissionStatus;
  final String? errorMessage;
  final String searchQuery;

  AddGuestContactsState copyWith({
    List<AddGuestContact>? contacts,
    bool? isLoading,
    Object? permissionStatus = _sentinel,
    Object? errorMessage = _sentinel,
    String? searchQuery,
  }) {
    return AddGuestContactsState(
      contacts: contacts ?? this.contacts,
      isLoading: isLoading ?? this.isLoading,
      permissionStatus: permissionStatus == _sentinel
          ? this.permissionStatus
          : permissionStatus as PermissionStatus?,
      errorMessage: errorMessage == _sentinel
          ? this.errorMessage
          : errorMessage as String?,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
