import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/friend_model.dart';
import '../../data/models/chat_message_model.dart';
import '../service_providers.dart';
import 'auth_controller.dart';

part 'friends_controller.g.dart';

@riverpod
class FriendsController extends _$FriendsController {
  Future<String> _getToken() async {
    final authState = ref.read(authControllerProvider).valueOrNull;
    var token = authState?['token'] as String? ?? '';
    if (token.isEmpty) {
      token = await ref.read(storageServiceProvider).getToken() ?? '';
    }
    return token;
  }

  @override
  FutureOr<List<FriendModel>> build() async {
    final token = await _getToken();
    if (token.isEmpty) return [];

    final api = ref.watch(apiServiceProvider);
    final rawFriends = await api.getFriends(token);
    return rawFriends.map((f) => FriendModel.fromJson(f as Map<String, dynamic>)).toList();
  }

  Future<void> refreshFriends() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final token = await _getToken();
      if (token.isEmpty) return [];

      final api = ref.read(apiServiceProvider);
      final rawFriends = await api.getFriends(token);
      return rawFriends.map((f) => FriendModel.fromJson(f as Map<String, dynamic>)).toList();
    });
  }

  Future<void> sendRequest(int recipientId) async {
    final token = await _getToken();
    if (token.isEmpty) throw Exception('Not authenticated');

    final api = ref.read(apiServiceProvider);
    await api.sendFriendRequest(token, recipientId);
  }
}

@riverpod
class ChatMessagesController extends _$ChatMessagesController {
  Future<String> _getToken() async {
    final authState = ref.read(authControllerProvider).valueOrNull;
    var token = authState?['token'] as String? ?? '';
    if (token.isEmpty) {
      token = await ref.read(storageServiceProvider).getToken() ?? '';
    }
    return token;
  }

  @override
  FutureOr<List<ChatMessageModel>> build(int friendId) async {
    final token = await _getToken();
    if (token.isEmpty) return [];

    final api = ref.watch(apiServiceProvider);
    final rawChats = await api.getChats(token, friendId);
    return rawChats.map((c) => ChatMessageModel.fromJson(c as Map<String, dynamic>)).toList();
  }

  Future<void> sendMessage(String message) async {
    final token = await _getToken();
    if (token.isEmpty) return;

    final api = ref.read(apiServiceProvider);
    final sent = await api.sendChat(token, friendId, message);
    
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data([...current, ChatMessageModel.fromJson(sent)]);
  }
}

@riverpod
class PendingRequestsController extends _$PendingRequestsController {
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
    return await api.getPendingFriendRequests(token);
  }

  Future<void> refreshRequests() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final token = await _getToken();
      if (token.isEmpty) return [];

      final api = ref.read(apiServiceProvider);
      return await api.getPendingFriendRequests(token);
    });
  }

  Future<void> acceptRequest(int friendshipId) async {
    state = const AsyncValue.loading();
    try {
      final token = await _getToken();
      if (token.isEmpty) return;

      final api = ref.read(apiServiceProvider);
      await api.acceptFriendRequest(token, friendshipId);

      // Refresh pending requests list
      final fresh = await api.getPendingFriendRequests(token);
      state = AsyncValue.data(fresh);

      // Refresh friends list
      ref.invalidate(friendsControllerProvider);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> declineRequest(int friendshipId) async {
    state = const AsyncValue.loading();
    try {
      final token = await _getToken();
      if (token.isEmpty) return;

      final api = ref.read(apiServiceProvider);
      await api.declineFriendRequest(token, friendshipId);

      // Refresh pending requests list
      final fresh = await api.getPendingFriendRequests(token);
      state = AsyncValue.data(fresh);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
