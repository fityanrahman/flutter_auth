import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageKeys {
  StorageKeys._();

  /// Access token used for authenticated requests.
  static const String token = 'token';

  /// Token used to get a new access token when the current one expires.
  static const String refreshToken = 'refresh_token';

  /// Logged-in user data (without tokens).
  static const String user = 'user';
}

class StorageServices {
  final _storage = const FlutterSecureStorage();

  /// WRITE STRING
  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// READ STRING
  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  /// DELETE
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  /// CLEAR ALL
  Future<void> clear() async {
    await _storage.deleteAll();
  }

  /// WRITE OBJECT
  Future<void> writeObject(String key, Map<String, dynamic> value) async {
    await write(key, jsonEncode(value));
  }

  /// READ OBJECT
  Future<Map<String, dynamic>?> readObject(String key) async {
    final data = await read(key);
    if (data == null) return null;

    try {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return null;
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // SESSION HELPERS
  // ---------------------------------------------------------------------------

  Future<String?> readToken() => read(StorageKeys.token);

  Future<String?> readRefreshToken() => read(StorageKeys.refreshToken);

  Future<Map<String, dynamic>?> readUser() => readObject(StorageKeys.user);

  /// Persists the tokens and the user after a successful login.
  Future<void> saveSession({
    required String accessToken,
    String? refreshToken,
    Map<String, dynamic>? user,
  }) async {
    await write(StorageKeys.token, accessToken);
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await write(StorageKeys.refreshToken, refreshToken);
    }
    if (user != null) {
      await writeObject(StorageKeys.user, user);
    }
  }

  /// Removes every value related to the current session.
  Future<void> clearSession() => clear();

  /// Whether the device has at least one token that can restore a session.
  Future<bool> hasSession() async {
    final token = await readToken();
    if (token != null && token.isNotEmpty) return true;

    final refreshToken = await readRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }
}
