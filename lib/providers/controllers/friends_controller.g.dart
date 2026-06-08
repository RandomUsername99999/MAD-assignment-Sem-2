// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$friendsControllerHash() => r'66b666cccaef396f158ecedb2e71cabc89f5bd65';

/// See also [FriendsController].
@ProviderFor(FriendsController)
final friendsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      FriendsController,
      List<FriendModel>
    >.internal(
      FriendsController.new,
      name: r'friendsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$friendsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FriendsController = AutoDisposeAsyncNotifier<List<FriendModel>>;
String _$chatMessagesControllerHash() =>
    r'1b7eae59b45bf1e3245fdd9a3be64e9181d11c51';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ChatMessagesController
    extends BuildlessAutoDisposeAsyncNotifier<List<ChatMessageModel>> {
  late final int friendId;

  FutureOr<List<ChatMessageModel>> build(int friendId);
}

/// See also [ChatMessagesController].
@ProviderFor(ChatMessagesController)
const chatMessagesControllerProvider = ChatMessagesControllerFamily();

/// See also [ChatMessagesController].
class ChatMessagesControllerFamily
    extends Family<AsyncValue<List<ChatMessageModel>>> {
  /// See also [ChatMessagesController].
  const ChatMessagesControllerFamily();

  /// See also [ChatMessagesController].
  ChatMessagesControllerProvider call(int friendId) {
    return ChatMessagesControllerProvider(friendId);
  }

  @override
  ChatMessagesControllerProvider getProviderOverride(
    covariant ChatMessagesControllerProvider provider,
  ) {
    return call(provider.friendId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatMessagesControllerProvider';
}

/// See also [ChatMessagesController].
class ChatMessagesControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          ChatMessagesController,
          List<ChatMessageModel>
        > {
  /// See also [ChatMessagesController].
  ChatMessagesControllerProvider(int friendId)
    : this._internal(
        () => ChatMessagesController()..friendId = friendId,
        from: chatMessagesControllerProvider,
        name: r'chatMessagesControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$chatMessagesControllerHash,
        dependencies: ChatMessagesControllerFamily._dependencies,
        allTransitiveDependencies:
            ChatMessagesControllerFamily._allTransitiveDependencies,
        friendId: friendId,
      );

  ChatMessagesControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.friendId,
  }) : super.internal();

  final int friendId;

  @override
  FutureOr<List<ChatMessageModel>> runNotifierBuild(
    covariant ChatMessagesController notifier,
  ) {
    return notifier.build(friendId);
  }

  @override
  Override overrideWith(ChatMessagesController Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChatMessagesControllerProvider._internal(
        () => create()..friendId = friendId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        friendId: friendId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    ChatMessagesController,
    List<ChatMessageModel>
  >
  createElement() {
    return _ChatMessagesControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesControllerProvider &&
        other.friendId == friendId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, friendId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ChatMessagesControllerRef
    on AutoDisposeAsyncNotifierProviderRef<List<ChatMessageModel>> {
  /// The parameter `friendId` of this provider.
  int get friendId;
}

class _ChatMessagesControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          ChatMessagesController,
          List<ChatMessageModel>
        >
    with ChatMessagesControllerRef {
  _ChatMessagesControllerProviderElement(super.provider);

  @override
  int get friendId => (origin as ChatMessagesControllerProvider).friendId;
}

String _$pendingRequestsControllerHash() =>
    r'029532ac75e7cbfd85ca8ad41624bcda161e3ce7';

/// See also [PendingRequestsController].
@ProviderFor(PendingRequestsController)
final pendingRequestsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      PendingRequestsController,
      List<dynamic>
    >.internal(
      PendingRequestsController.new,
      name: r'pendingRequestsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$pendingRequestsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PendingRequestsController = AutoDisposeAsyncNotifier<List<dynamic>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
