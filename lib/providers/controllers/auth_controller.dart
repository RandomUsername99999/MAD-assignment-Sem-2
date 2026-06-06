import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:useful_app/data/storage_service.dart';
import 'package:useful_app/data/api_service.dart';
import 'package:useful_app/providers/service_providers.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  late StorageService _storageService;
  late ApiService _apiService;

  @override
  Future<Map<String, dynamic>?> build() async {
    _storageService = ref.watch(storageServiceProvider);
    _apiService = ref.watch(apiServiceProvider);

    await Future.delayed(Duration.zero);

    final token = await _storageService.getToken();
    if (token != null) {
      final cachedProfile = await _storageService.getProfile();
      return cachedProfile ?? {'name': 'User', 'email': ''};
    }
    return null;
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final Map<String, dynamic> userData = await _apiService.login(
        email,
        password,
      );

      // Save Auth Token
      await _storageService.saveToken(userData['token']);
      if (userData['refresh_token'] != null) {
        await _storageService.saveRefreshToken(userData['refresh_token']);
      }

      // 💡 FIX: Safely parse the nested 'user' map object
      final userMap = userData['user'] as Map<String, dynamic>? ?? {};
      final String userName = userMap['name'] ?? 'User';
      final String userEmail = userMap['email'] ?? '';

      // Save profile info to local storage
      await _storageService.saveProfile(userName, userEmail);

      // Update state with the clean profile map
      final profile = {'name': userName, 'email': userEmail};
      state = AsyncValue.data(profile);
    } catch (error, stackTrace) {
      // Reset state to data(null) so the UI layout stays intact
      state = const AsyncValue.data(null);
      // Throw the error forward to the UI's local try/catch block
      rethrow;
    }
  }

  Future<void> register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    state = const AsyncValue.loading();
    try {
      final Map<String, dynamic> userData = await _apiService.register(
        name,
        email,
        password,
        confirmPassword,
      );

      // Save Auth Token
      await _storageService.saveToken(userData['token']);
      if (userData['refresh_token'] != null) {
        await _storageService.saveRefreshToken(userData['refresh_token']);
      }

      // 💡 FIX: Safely parse the nested 'user' map object here too
      final userMap = userData['user'] as Map<String, dynamic>? ?? {};
      final String userName = userMap['name'] ?? 'User';
      final String userEmail = userMap['email'] ?? '';

      // Save profile info to local storage
      await _storageService.saveProfile(userName, userEmail);

      // Update state with the clean profile map
      final profile = {'name': userName, 'email': userEmail};
      state = AsyncValue.data(profile);
    } catch (error, stackTrace) {
      // Reset state to data(null) and rethrow for registration errors too
      state = const AsyncValue.data(null);
      rethrow;
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    await _storageService.deleteTokens();
    state = const AsyncValue.data(null);
  }
}
