import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageKeys {
  StorageKeys._();

  static const String token = 'token';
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
      return jsonDecode(data);
    } catch (_) {
      return null;
    }
  }
}
