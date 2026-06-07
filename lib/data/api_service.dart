import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = "http://10.177.121.160:8000/api/v1";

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

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$_baseUrl/login');

    debugPrint('🚀 [API REQ] POST: $url');
    debugPrint('📦 [API REQ BODY]: ${jsonEncode({'email': email})}');

    try {
      final response = await http
          .post(
            url,
            headers: _headers(),
            body: jsonEncode({'login': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 5));

      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');
      debugPrint('📄 [API RES BODY]: ${response.body}');

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return responseData;
      } else {
        final errorMessage =
            responseData['message'] ?? 'Invalid username or password.';
        throw Exception(errorMessage);
      }
    } catch (e) {
      debugPrint('❌ [API ERROR]: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {
    final url = Uri.parse('$_baseUrl/register');

    debugPrint('🚀 [API REQ] POST: $url');
    debugPrint(
      '📦 [API REQ BODY]: ${jsonEncode({'name': username, 'email': email})}',
    );

    try {
      final response = await http
          .post(
            url,
            headers: _headers(),
            body: jsonEncode({
              'username': username,
              'email': email,
              'password': password,
              'password_confirmation': confirmPassword,
            }),
          )
          .timeout(const Duration(seconds: 5));

      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');
      debugPrint('📄 [API RES BODY]: ${response.body}');

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return responseData;
      } else {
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

  Future<http.Response> executeRaw({
    required String endpoint,
    required String method,
    required String payload,
    String? token,
  }) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final headers = _headers(token: token);

    debugPrint('🚀 [OFFLINE QUEUE REQ] $method: $url');
    if (payload.isNotEmpty) debugPrint('📦 [QUEUE BODY]: $payload');

    try {
      final http.Response response;
      switch (method.toUpperCase()) {
        case 'POST':
          response = await http
              .post(url, headers: headers, body: payload)
              .timeout(const Duration(seconds: 5));
          break;
        case 'PUT':
          response = await http
              .put(url, headers: headers, body: payload)
              .timeout(const Duration(seconds: 5));
          break;
        case 'DELETE':
          response = await http
              .delete(url, headers: headers)
              .timeout(const Duration(seconds: 5));
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }

      debugPrint('📥 [OFFLINE QUEUE RES STATUS]: ${response.statusCode}');
      return response;
    } catch (e) {
      debugPrint('❌ [OFFLINE QUEUE ERROR]: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getEvents(String token) async {
    final url = Uri.parse('$_baseUrl/events');
    debugPrint('🚀 [API REQ] GET: $url');

    try {
      final response = await http
          .get(url, headers: _headers(token: token))
          .timeout(const Duration(seconds: 5));

      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as List<dynamic>;
      } else {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        throw Exception(responseData['message'] ?? 'Failed to fetch events.');
      }
    } catch (e) {
      debugPrint('❌ [API ERROR]: $e');
      rethrow;
    }
  }
}
