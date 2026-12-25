import 'package:excel/excel.dart' show Excel;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

enum ContactImportStatus {
  granted,
  limited,
  denied,
  permanentlyDenied,
  restricted,
}

class ContactCard {
  const ContactCard({required this.name, this.phone});

  final String name;
  final String? phone;
}

class ContactImportResult {
  const ContactImportResult({required this.status, this.contacts = const []});

  final ContactImportStatus status;
  final List<ContactCard> contacts;
}

typedef ContactPermissionRequester = Future<PermissionStatus> Function();
typedef ContactLoader = Future<List<Contact>> Function();

class DeviceContactGateway {
  DeviceContactGateway({
    ContactPermissionRequester? requestReadPermission,
    ContactLoader? loadContacts,
  }) : _requestReadPermission =
           requestReadPermission ?? _requestDeviceContactPermission,
       _loadContacts = loadContacts ?? _loadDeviceContacts;

  final ContactPermissionRequester _requestReadPermission;
  final ContactLoader _loadContacts;

  Future<ContactImportResult> importContacts() async {
    final permission = await _requestReadPermission();
    final status = switch (permission) {
      PermissionStatus.granted => ContactImportStatus.granted,
      PermissionStatus.limited => ContactImportStatus.limited,
      PermissionStatus.permanentlyDenied =>
        ContactImportStatus.permanentlyDenied,
      PermissionStatus.restricted => ContactImportStatus.restricted,
      PermissionStatus.denied ||
      PermissionStatus.notDetermined => ContactImportStatus.denied,
    };

    if (status != ContactImportStatus.granted &&
        status != ContactImportStatus.limited) {
      return ContactImportResult(status: status);
    }

    final contacts = await _loadContacts();
    return ContactImportResult(
      status: status,
      contacts: contacts
          .map(
            (contact) => ContactCard(
              name: contact.displayName?.trim() ?? '',
              phone: contact.phones.isEmpty
                  ? null
                  : contact.phones.first.number,
            ),
          )
          .where((contact) => contact.name.isNotEmpty)
          .toList(growable: false),
    );
  }
}

Future<PermissionStatus> _requestDeviceContactPermission() {
  return FlutterContacts.permissions.request(PermissionType.read);
}

Future<List<Contact>> _loadDeviceContacts() {
  return FlutterContacts.getAll(
    properties: {ContactProperty.name, ContactProperty.phone},
  );
}

class LocalBiometricGateway {
  LocalBiometricGateway({
    LocalAuthentication? authentication,
    this.supportsBiometrics,
    this.authenticateOverride,
  }) : _authentication = authentication ?? LocalAuthentication();

  final LocalAuthentication _authentication;
  final Future<bool> Function()? supportsBiometrics;
  final Future<bool> Function(String reason)? authenticateOverride;

  Future<bool> canAuthenticate() {
    return supportsBiometrics?.call() ?? _authentication.canCheckBiometrics;
  }

  Future<bool> authenticate(String reason) {
    final override = authenticateOverride;
    if (override != null) {
      return override(reason);
    }
    return _authentication.authenticate(
      localizedReason: reason,
      biometricOnly: true,
    );
  }
}

abstract interface class SecretStore {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> delete(String key);
}

class DeviceSecretStore implements SecretStore {
  DeviceSecretStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class DeviceFileGateway {
  Future<Uri?> save({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) {
    return FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
    );
  }
}

class DeviceShareGateway {
  Future<ShareResult> shareText({required String text, String? title}) {
    return SharePlus.instance.share(ShareParams(text: text, title: title));
  }

  Future<ShareResult> shareFile({
    required Uint8List bytes,
    required String fileName,
    required String mimeType,
    String? text,
  }) {
    return SharePlus.instance.share(
      ShareParams(
        text: text,
        files: [XFile.fromData(bytes, name: fileName, mimeType: mimeType)],
      ),
    );
  }
}

class ReceiptPhotoGateway {
  ReceiptPhotoGateway({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<XFile?> capture() {
    return _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
  }
}

class DocumentFactory {
  Future<Uint8List> createPdf(List<pw.Widget> pages) async {
    final document = pw.Document();
    final regular = pw.Font.ttf(
      await rootBundle.load('assets/fonts/NotoSans.ttf'),
    );
    final devanagari = pw.Font.ttf(
      await rootBundle.load('assets/fonts/NotoSansDevanagari.ttf'),
    );
    final theme = pw.ThemeData.withFont(
      base: regular,
      bold: regular,
      italic: regular,
      boldItalic: regular,
      fontFallback: [devanagari],
    );
    document.addPage(pw.MultiPage(theme: theme, build: (_) => pages));
    return Uint8List.fromList(await document.save());
  }

  Uint8List createWorkbook(void Function(Excel workbook) build) {
    final workbook = Excel.createExcel();
    build(workbook);
    final bytes = workbook.encode();
    if (bytes == null) {
      throw StateError('The workbook could not be encoded.');
    }
    return Uint8List.fromList(bytes);
  }
}
