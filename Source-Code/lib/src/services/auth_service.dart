import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/local_account.dart';

class AuthResult {
  const AuthResult._({this.account, this.error});

  factory AuthResult.success(LocalAccount account) =>
      AuthResult._(account: account);

  factory AuthResult.failure(String message) => AuthResult._(error: message);

  final LocalAccount? account;
  final String? error;

  bool get isSuccess => account != null;
}

/// Offline-only local authentication service using salted hashing in JSON.
/// No external API or cloud service is used.
class AuthService {
  static const _accountsKey = 'copywise_local_accounts_v1';
  static const _activeEmailKey = 'copywise_active_email_v1';

  String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  /// Deterministic offline salted digest so plaintext passwords are never stored.
  String _hashPassword(String password, String salt) {
    final input = utf8.encode('$salt::$password::copywise_local_v1');
    var h1 = 0x811c9dc5;
    var h2 = 0x01000193;
    for (var round = 0; round < 64; round++) {
      for (final byte in input) {
        h1 ^= (byte + round) & 0xFF;
        h1 = (h1 * 0x01000193) & 0xFFFFFFFF;
        h2 ^= ((byte ^ round) + (h1 & 0xFF)) & 0xFF;
        h2 = (h2 * 0x85EBCA6B) & 0xFFFFFFFF;
      }
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}'
        '${h2.toRadixString(16).padLeft(8, '0')}';
  }

  Future<List<LocalAccount>> loadAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_accountsKey) ?? const [];
    final accounts = <LocalAccount>[];
    for (final item in raw) {
      try {
        accounts.add(LocalAccount.fromJson(item));
      } catch (_) {
        // Ignore malformed local records.
      }
    }
    return accounts;
  }

  Future<void> _saveAccounts(List<LocalAccount> accounts) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _accountsKey,
      accounts.map((a) => a.toJson()).toList(growable: false),
    );
  }

  Future<LocalAccount?> loadActiveAccount() async {
    final prefs = await SharedPreferences.getInstance();
    final activeEmail = prefs.getString(_activeEmailKey);
    if (activeEmail == null || activeEmail.isEmpty) return null;
    final accounts = await loadAccounts();
    for (final account in accounts) {
      if (account.email == activeEmail) return account;
    }
    return null;
  }

  Future<AuthResult> signUp({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await loadAccounts();
    if (accounts.any((a) => a.email == normalizedEmail)) {
      return AuthResult.failure('An account with this email already exists.');
    }

    final salt = _generateSalt();
    final account = LocalAccount(
      email: normalizedEmail,
      displayName: displayName.trim(),
      passwordHash: _hashPassword(password, salt),
      salt: salt,
      createdAt: DateTime.now(),
    );

    await _saveAccounts([account, ...accounts]);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_activeEmailKey, account.email);
    return AuthResult.success(account);
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await loadAccounts();
    LocalAccount? match;
    for (final account in accounts) {
      if (account.email == normalizedEmail) {
        match = account;
        break;
      }
    }
    if (match == null) {
      return AuthResult.failure('No local account found for this email.');
    }
    final expected = _hashPassword(password, match.salt);
    if (expected != match.passwordHash) {
      return AuthResult.failure('Incorrect password. Please try again.');
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_activeEmailKey, match.email);
    return AuthResult.success(match);
  }

  Future<AuthResult> switchAccount(String email) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await loadAccounts();
    for (final account in accounts) {
      if (account.email == normalizedEmail) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_activeEmailKey, account.email);
        return AuthResult.success(account);
      }
    }
    return AuthResult.failure('Saved account not found on this device.');
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_activeEmailKey);
  }
}
