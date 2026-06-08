import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../service_providers.dart';
import 'auth_controller.dart';

part 'organization_controller.g.dart';

@riverpod
class OrganizationController extends _$OrganizationController {
  Future<String> _getToken() async {
    final authState = ref.read(authControllerProvider).valueOrNull;
    var token = authState?['token'] as String? ?? '';
    if (token.isEmpty) {
      token = await ref.read(storageServiceProvider).getToken() ?? '';
    }
    return token;
  }

  @override
  FutureOr<List<dynamic>> build() async {
    final token = await _getToken();
    if (token.isEmpty) return [];

    final api = ref.watch(apiServiceProvider);
    return await api.getOrganizations(token);
  }

  Future<void> joinOrg(int orgId) async {
    state = const AsyncValue.loading();
    try {
      final token = await _getToken();
      if (token.isEmpty) throw Exception('Not authenticated');

      final api = ref.read(apiServiceProvider);
      await api.joinOrganization(token, orgId);
      
      // Reload list
      final fresh = await api.getOrganizations(token);
      state = AsyncValue.data(fresh);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createOrg(String name, String? description) async {
    state = const AsyncValue.loading();
    try {
      final token = await _getToken();
      if (token.isEmpty) throw Exception('Not authenticated');

      final api = ref.read(apiServiceProvider);
      await api.createOrganization(token, name, description);
      
      // Reload list
      final fresh = await api.getOrganizations(token);
      state = AsyncValue.data(fresh);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
