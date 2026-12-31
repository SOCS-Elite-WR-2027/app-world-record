import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// User-scoped local storage wrapper enforcing tenant/user isolation and
/// basic encoding for sensitive keys stored offline.
class SecureStorageService {
  String _scopedKey(String userId, String key) {
    final cleanUser = userId.trim().toLowerCase();
    final userTag = base64Url.encode(utf8.encode(cleanUser)).replaceAll('=', '');
    return 'tm_sec_${userTag}_$key';
  }

  String _encode(String value) => base64Url.encode(utf8.encode(value));

  String _decode(String encoded) {
    try {
      return utf8.decode(base64Url.decode(encoded));
    } catch (_) {
      return '';
    }
  }

  Future<void> writeUserString({
    required String userId,
    required String key,
    required String value,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_scopedKey(userId, key), _encode(value));
  }

  Future<String?> readUserString({
    required String userId,
    required String key,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_scopedKey(userId, key));
    if (raw == null) return null;
    return _decode(raw);
  }

  Future<void> deleteUserKey({
    required String userId,
    required String key,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_scopedKey(userId, key));
  }

  Future<void> clearUserData(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final prefix = _scopedKey(userId, '');
    final keysToRemove = prefs.getKeys().where((k) => k.startsWith(prefix)).toList();
    for (final k in keysToRemove) {
      await prefs.remove(k);
    }
  }
}
