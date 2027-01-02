import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/platform/device_integrations.dart';

void main() {
  test('denied contact permission does not read contacts', () async {
    var contactsRead = false;
    final gateway = DeviceContactGateway(
      requestReadPermission: () async => PermissionStatus.denied,
      loadContacts: () async {
        contactsRead = true;
        return const <Contact>[];
      },
    );

    final result = await gateway.importContacts();

    expect(result.status, ContactImportStatus.denied);
    expect(result.contacts, isEmpty);
    expect(contactsRead, isFalse);
  });
}
