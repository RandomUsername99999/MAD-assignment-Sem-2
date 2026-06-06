import 'package:flutter/foundation.dart'; // 💡 Required for kIsWeb
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  // 💡 Initialized dynamically in the constructor
  late final FlutterSecureStorage _storage;

  StorageService() {
    // 💡 Check if the app is running in Chrome/Web vs Mobile
    if (kIsWeb) {
      _storage = const FlutterSecureStorage(
        webOptions: WebOptions(dbName: 'CalendarX', publicKey: 'Auth'),
      );
    } else {
      // 💡 FIXED: Replaced biometrics with secure, seamless background encryption
      _storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
      );
    }
  }

  // --- Auth Token ---
  Future<void> saveToken(String token) async {
    await _storage.write(key: "auth_token", value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: "auth_token");
  }

  // --- Refresh Token ---
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: "refresh_token", value: token);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: "refresh_token");
  }

  // --- Profile Cache ---
  Future<void> saveProfile(String name, String email) async {
    await _storage.write(key: "user_name", value: name);
    await _storage.write(key: "user_email", value: email);
  }

  Future<Map<String, String>?> getProfile() async {
    final name = await _storage.read(key: "user_name");
    final email = await _storage.read(key: "user_email");
    if (name != null && email != null) {
      return {'name': name, 'email': email};
    }
    return null;
  }

  // --- Clear Everything on Logout ---
  Future<void> deleteTokens() async {
    await _storage.delete(key: "auth_token");
    await _storage.delete(key: "refresh_token");
    await _storage.delete(key: "user_name");
    await _storage.delete(key: "user_email");
  }
}
