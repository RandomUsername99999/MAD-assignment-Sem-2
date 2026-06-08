import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = "http://10.177.121.67:8000/api/v1";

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
    debugPrint('🔑 [HEADERS]: $headers');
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
      if (response.statusCode >= 400) {
        debugPrint('📄 [OFFLINE QUEUE RES BODY]: ${response.body}');
      }
      return response;
    } catch (e) {
      debugPrint('❌ [OFFLINE QUEUE ERROR]: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUnifiedCalendar(String token) async {
    final url = Uri.parse('$_baseUrl/calendar');
    debugPrint('🚀 [API REQ] GET: $url');

    try {
      final response = await http
          .get(url, headers: _headers(token: token))
          .timeout(const Duration(seconds: 5));

      debugPrint('📥 [API RES STATUS]: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        // Return the inner 'data' block containing both events and tasks arrays
        return jsonResponse['data'] as Map<String, dynamic>;
      } else {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        throw Exception(
          responseData['message'] ?? 'Failed to fetch unified calendar.',
        );
      }
    } catch (e) {
      debugPrint('❌ [API ERROR]: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getFriends(String token) async {
    final url = Uri.parse('$_baseUrl/friends');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as List<dynamic>;
      }
      throw Exception('Failed to load friends');
    } catch (e) {
      debugPrint('Error loading friends: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getChats(String token, int friendId) async {
    final url = Uri.parse('$_baseUrl/chats/$friendId');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as List<dynamic>;
      }
      throw Exception('Failed to load chats');
    } catch (e) {
      debugPrint('Error loading chats: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> sendChat(String token, int friendId, String message) async {
    final url = Uri.parse('$_baseUrl/chats');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'receiver_id': friendId, 'message': message}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as Map<String, dynamic>;
      }
      throw Exception('Failed to send message');
    } catch (e) {
      debugPrint('Error sending chat: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getOrganizations(String token) async {
    final url = Uri.parse('$_baseUrl/organizations');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as List<dynamic>;
      }
      throw Exception('Failed to load organizations');
    } catch (e) {
      debugPrint('Error loading organizations: $e');
      rethrow;
    }
  }

  Future<void> joinOrganization(String token, int organizationId) async {
    final url = Uri.parse('$_baseUrl/organizations/join');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'organization_id': organizationId}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to join organization');
      }
    } catch (e) {
      debugPrint('Error joining org: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    final url = Uri.parse('$_baseUrl/profile');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as Map<String, dynamic>;
      }
      throw Exception('Failed to load profile');
    } catch (e) {
      debugPrint('Error loading profile: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updateProfile(String token, String name, String email) async {
    final url = Uri.parse('$_baseUrl/profile');
    try {
      final response = await http.put(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'name': name, 'email': email}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as Map<String, dynamic>;
      }
      throw Exception('Failed to update profile');
    } catch (e) {
      debugPrint('Error updating profile: $e');
      rethrow;
    }
  }

  // --- Users Search ---
  Future<List<dynamic>> searchUsers(String token, String query) async {
    final url = Uri.parse('$_baseUrl/users/search?query=${Uri.encodeComponent(query)}');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as List<dynamic>;
      }
      throw Exception('Failed to search users');
    } catch (e) {
      debugPrint('Error searching users: $e');
      rethrow;
    }
  }

  // --- Friend Requests ---
  Future<void> sendFriendRequest(String token, int recipientId) async {
    final url = Uri.parse('$_baseUrl/friends/request');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'recipient_id': recipientId}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode != 200 && response.statusCode != 201) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        throw Exception(body['message'] ?? 'Failed to send friend request');
      }
    } catch (e) {
      debugPrint('Error sending friend request: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getPendingFriendRequests(String token) async {
    final url = Uri.parse('$_baseUrl/friends/requests');
    try {
      final response = await http.get(url, headers: _headers(token: token)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as List<dynamic>;
      }
      throw Exception('Failed to load pending requests');
    } catch (e) {
      debugPrint('Error loading pending requests: $e');
      rethrow;
    }
  }

  Future<void> acceptFriendRequest(String token, int friendshipId) async {
    final url = Uri.parse('$_baseUrl/friends/accept');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'friendship_id': friendshipId}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        throw Exception(body['message'] ?? 'Failed to accept friend request');
      }
    } catch (e) {
      debugPrint('Error accepting request: $e');
      rethrow;
    }
  }

  Future<void> declineFriendRequest(String token, int friendshipId) async {
    final url = Uri.parse('$_baseUrl/friends/decline');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({'friendship_id': friendshipId}),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        throw Exception(body['message'] ?? 'Failed to decline friend request');
      }
    } catch (e) {
      debugPrint('Error declining request: $e');
      rethrow;
    }
  }

  // --- Create Organization ---
  Future<Map<String, dynamic>> createOrganization(String token, String name, String? description) async {
    final url = Uri.parse('$_baseUrl/organizations');
    try {
      final response = await http.post(
        url,
        headers: _headers(token: token),
        body: jsonEncode({
          'name': name,
          'description': description,
        }),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        return body['data'] as Map<String, dynamic>;
      }
      final Map<String, dynamic> body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Failed to create organization');
    } catch (e) {
      debugPrint('Error creating organization: $e');
      rethrow;
    }
  }
}
