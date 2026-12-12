import 'dart:convert';

import '../../core/platform/device_integrations.dart';

class AppLockService {
  AppLockService({
    required this._secretStore,
    required this._biometricGateway,
  });

  static const _pinKey = 'kitty_manager_pin';

  final SecretStore _secretStore;
  final LocalBiometricGateway _biometricGateway;

  Future<bool> isEnabled() async => await _secretStore.read(_pinKey) != null;

  Future<void> configurePin(String pin) async {
    if (!RegExp(r'^\d{4,8}$').hasMatch(pin)) {
      throw ArgumentError('Enter a PIN of 4 to 8 digits.');
    }
    await _secretStore.write(_pinKey, base64Url.encode(utf8.encode(pin)));
  }

  Future<void> disable() => _secretStore.delete(_pinKey);

  Future<bool> verifyPin(String pin) async {
    final encoded = await _secretStore.read(_pinKey);
    if (encoded == null) return true;
    return encoded == base64Url.encode(utf8.encode(pin));
  }

  Future<bool> verifyBiometric(String reason) =>
      _biometricGateway.authenticate(reason);
}
