import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../service_providers.dart';
import 'auth_controller.dart';

part 'profile_controller.g.dart';

@riverpod
class ProfileController extends _$ProfileController {
  @override
  FutureOr<Map<String, dynamic>> build() async {
    final authState = ref.watch(authControllerProvider).valueOrNull;
    final token = authState?['token'] as String?;
    if (token == null || token.isEmpty) return {};

    final api = ref.watch(apiServiceProvider);
    return await api.getProfile(token);
  }

  Future<void> updateProfile({required String name, required String email}) async {
    final authState = ref.read(authControllerProvider).valueOrNull;
    final token = authState?['token'] as String?;
    if (token == null || token.isEmpty) return;

    state = const AsyncValue.loading();
    try {
      final api = ref.read(apiServiceProvider);
      final updated = await api.updateProfile(token, name, email);
      state = AsyncValue.data(updated);

      // Cache profile locally in storage service
      final storage = ref.read(storageServiceProvider);
      await storage.saveProfile(name, email);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
