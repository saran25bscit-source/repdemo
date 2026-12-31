import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthResult {
  const AuthResult({required this.success, this.errorMessage});

  final bool success;
  final String? errorMessage;
}

class AuthService {
  static const _usersKey = 'shiftaid_users';
  static const _sessionEmailKey = 'shiftaid_session_email';
  static const _sessionNameKey = 'shiftaid_session_name';

  /// Simple deterministic salted digest (offline-first, no external crypto dep).
  /// For production backend auth, replace with server-side bcrypt/Argon2 over HTTPS.
  String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt::$password::$salt');
    var h1 = 0x811c9dc5;
    var h2 = 0x01000193;
    for (final b in bytes) {
      h1 ^= b;
      h1 = (h1 * 0x01000193) & 0xFFFFFFFF;
      h2 = (h2 ^ (b + 0x9e3779b9 + ((h2 << 6) & 0xFFFFFFFF) + (h2 >> 2))) &
          0xFFFFFFFF;
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}${h2.toRadixString(16).padLeft(8, '0')}';
  }

  Future<Map<String, dynamic>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return {};
    return Map<String, dynamic>.from(jsonDecode(raw) as Map);
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();
    if (users.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        errorMessage: 'An account with this email already exists.',
      );
    }

    final salt = normalizedEmail;
    users[normalizedEmail] = {
      'name': name.trim(),
      'hash': _hashPassword(password, salt),
    };

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
    await prefs.setString(_sessionEmailKey, normalizedEmail);
    await prefs.setString(_sessionNameKey, name.trim());
    return const AuthResult(success: true);
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();
    final entry = users[normalizedEmail];
    if (entry == null) {
      return const AuthResult(
        success: false,
        errorMessage: 'Invalid email or password.',
      );
    }

    final userMap = Map<String, dynamic>.from(entry as Map);
    final expectedHash = userMap['hash'] as String?;
    final actualHash = _hashPassword(password, normalizedEmail);
    if (expectedHash != actualHash) {
      return const AuthResult(
        success: false,
        errorMessage: 'Invalid email or password.',
      );
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionEmailKey, normalizedEmail);
    await prefs.setString(_sessionNameKey, (userMap['name'] as String?) ?? '');
    return const AuthResult(success: true);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionEmailKey);
    await prefs.remove(_sessionNameKey);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_sessionEmailKey);
    return email != null && email.isNotEmpty;
  }
}
