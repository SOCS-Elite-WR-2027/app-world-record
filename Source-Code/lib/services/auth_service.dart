import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthResult {
  const AuthResult({required this.success, this.message, this.userName, this.email});

  final bool success;
  final String? message;
  final String? userName;
  final String? email;
}

/// Offline-first authentication service storing salted credential hashes locally.
class AuthService {
  static const _keyEmail = 'auth_email';
  static const _keyName = 'auth_name';
  static const _keyPasswordHash = 'auth_password_hash';
  static const _keySignedIn = 'auth_signed_in';

  String _hashPassword(String email, String password) {
    final normalized = email.trim().toLowerCase();
    final bytes = utf8.encode('tollmate_salt::$normalized::$password');
    // Lightweight deterministic mixing hash for local demo persistence.
    var h1 = 0x811c9dc5;
    var h2 = 0x1b873593;
    for (final b in bytes) {
      h1 ^= b;
      h1 = (h1 * 0x01000193) & 0xffffffff;
      h2 ^= (b + h1) & 0xff;
      h2 = (h2 * 0x85ebca6b) & 0xffffffff;
    }
    return base64Url.encode(utf8.encode('${h1.toRadixString(16)}:${h2.toRadixString(16)}'));
  }

  Future<bool> isSignedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySignedIn) ?? false;
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = name.trim();

    await prefs.setString(_keyName, cleanName);
    await prefs.setString(_keyEmail, cleanEmail);
    await prefs.setString(_keyPasswordHash, _hashPassword(cleanEmail, password));
    await prefs.setBool(_keySignedIn, true);

    return AuthResult(
      success: true,
      message: 'Account created successfully.',
      userName: cleanName,
      email: cleanEmail,
    );
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_keyEmail);
    final savedHash = prefs.getString(_keyPasswordHash);
    final savedName = prefs.getString(_keyName) ?? 'TollMate Driver';
    final cleanEmail = email.trim().toLowerCase();

    if (savedEmail == null || savedHash == null) {
      return const AuthResult(
        success: false,
        message: 'No account found. Please register first.',
      );
    }

    if (cleanEmail != savedEmail || _hashPassword(cleanEmail, password) != savedHash) {
      return const AuthResult(
        success: false,
        message: 'Invalid email or password.',
      );
    }

    await prefs.setBool(_keySignedIn, true);
    return AuthResult(
      success: true,
      message: 'Welcome back!',
      userName: savedName,
      email: cleanEmail,
    );
  }

  Future<AuthResult> sendPasswordReset({required String email}) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!cleanEmail.contains('@')) {
      return const AuthResult(
        success: false,
        message: 'Please enter a valid email address.',
      );
    }
    return AuthResult(
      success: true,
      message: 'Password reset instructions sent to $cleanEmail.',
      email: cleanEmail,
    );
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySignedIn, false);
  }
}
