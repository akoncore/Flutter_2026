import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keychain (iOS) / Keystore-backed storage (Android) for the auth token.
/// Anything that lets someone be you goes here - never shared_preferences.
class SecureStore {
  SecureStore() : _storage = const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const _tokenKey = 'auth_token';

  Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  Future<String?> readToken() async {
    try {
      return await _storage.read(key: _tokenKey);
    } on Exception {
      // Android can invalidate the key (e.g. lock screen removed): the stored
      // value is unreadable. Treat as signed out and wipe the dead entry.
      await clear();
      return null;
    }
  }

  Future<void> clear() => _storage.delete(key: _tokenKey);
}
