import 'dart:convert';
import 'package:flutter/foundation.dart'; // 💡 Required for debugPrint
import 'package:http/http.dart' as http;

class ApiService {
  // 💡 Remember: Change '127.0.0.1' to your computer's local IP (e.g. 192.168.1.X) if running on Wi-Fi!
  final String _baseUrl = "http://10.177.121.216:8000/api/v1";

  // central header configuration
  Map<String, String> _headers({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  // --- LOGIN WITH TIMEOUT & LOGGING ---
  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$_baseUrl/login');

    // 🌐 Log outgoing request details to terminal
    debugPrint('🚀 [API REQ] POST: $url');
    debugPrint('📦 [API REQ BODY]: ${jsonEncode({'email': email})}');

    try {
      final response = await http
          .post(
            url,
            headers: _headers(),
            body: jsonEncode({'login': email, 'password': password}),
          )
          .timeout(
            const Duration(seconds: 5),
          ); // 💡 Cuts the connection line after 5 seconds if backend is offline

      // 📥 Log response details
      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');
      debugPrint('📄 [API RES BODY]: ${response.body}');

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return responseData;
      } else {
        // 💡 Parse dynamic error messages directly out of Laravel's Jetstream response payload
        final errorMessage =
            responseData['message'] ?? 'Invalid username or password.';
        throw Exception(errorMessage);
      }
    } catch (e) {
      debugPrint(
        '❌ [API ERROR]: $e',
      ); // Automatically logs TimeoutException if server is down!
      rethrow;
    }
  }

  // --- REGISTER WITH TIMEOUT & LOGGING ---
  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    final url = Uri.parse('$_baseUrl/register');

    debugPrint('🚀 [API REQ] POST: $url');
    debugPrint(
      '📦 [API REQ BODY]: ${jsonEncode({'name': name, 'email': email})}',
    );

    try {
      final response = await http
          .post(
            url,
            headers: _headers(),
            body: jsonEncode({
              'name': name,
              'email': email,
              'password': password,
              'password_confirmation': confirmPassword,
            }),
          )
          .timeout(
            const Duration(seconds: 5),
          ); // 💡 Cuts the line after 5 seconds

      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');
      debugPrint('📄 [API RES BODY]: ${response.body}');

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return responseData;
      } else {
        // 💡 Loop through and extract Laravel validation array mappings if they exist
        if (responseData['errors'] != null) {
          final Map<String, dynamic> errors = responseData['errors'];
          if (errors.values.isNotEmpty) {
            final firstErrorList = errors.values.first as List;
            throw Exception(firstErrorList.first.toString());
          }
        }
        final errorMessage = responseData['message'] ?? 'Registration failed.';
        throw Exception(errorMessage);
      }
    } catch (e) {
      debugPrint('❌ [API ERROR]: $e');
      rethrow;
    }
  }
}
