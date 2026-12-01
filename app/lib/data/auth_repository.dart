import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'app_database.dart';
import 'models/user.dart';

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
}

class AuthRepository {
  static const _sessionKey = 'user_id';
  static const startingCents = 1000000 * 100;

  String _hash(String salt, String password) =>
      sha256.convert(utf8.encode('$salt$password')).toString();

  Future<User> signUp(String email, String password) async {
    if (!email.contains('@')) throw const AuthException('Invalid email');
    if (password.length < 6) throw const AuthException('Password too short (min 6)');
    final db = await AppDatabase.instance;
    final salt = base64Url.encode(List.generate(16, (_) => Random.secure().nextInt(256)));
    try {
      final id = await db.insert('users', {
        'email': email.toLowerCase(),
        'salt': salt,
        'hash': _hash(salt, password),
        'balance_cents': startingCents,
      });
      return await _open(User(id, email.toLowerCase(), startingCents));
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) throw const AuthException('Email already registered');
      rethrow;
    }
  }

  Future<User> login(String email, String password) async {
    final db = await AppDatabase.instance;
    final rows = await db.query('users', where: 'email = ?', whereArgs: [email.toLowerCase()]);
    if (rows.isEmpty || rows.first['hash'] != _hash(rows.first['salt'] as String, password)) {
      throw const AuthException('Invalid email or password');
    }
    return _open(User.fromMap(rows.first));
  }

  Future<User?> restore() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt(_sessionKey);
    if (id == null) return null;
    final db = await AppDatabase.instance;
    final rows = await db.query('users', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : User.fromMap(rows.first);
  }

  Future<void> logout() async =>
      (await SharedPreferences.getInstance()).remove(_sessionKey);

  Future<User> _open(User user) async {
    await (await SharedPreferences.getInstance()).setInt(_sessionKey, user.id);
    return user;
  }
}