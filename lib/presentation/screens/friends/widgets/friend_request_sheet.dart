import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/providers/controllers/friends_controller.dart';
import 'package:useful_app/providers/service_providers.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';

class FriendRequestSheet extends ConsumerStatefulWidget {
  const FriendRequestSheet({super.key});

  @override
  ConsumerState<FriendRequestSheet> createState() => _FriendRequestSheetState();
}

class _FriendRequestSheetState extends ConsumerState<FriendRequestSheet> {
  final _searchController = TextEditingController();
  List<dynamic> _searchResults = [];
  bool _isSearching = false;
  String? _searchError;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _performSearch(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _searchError = null;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      final token = await ref.read(storageServiceProvider).getToken() ?? '';
      final api = ref.read(apiServiceProvider);
      final results = await api.searchUsers(token, query);
      setState(() {
        _searchResults = results;
      });
    } catch (e) {
      setState(() {
        _searchError = e.toString();
      });
    } finally {
      setState(() {
        _isSearching = false;
      });
    }
  }

  Future<void> _sendRequest(int userId, String name) async {
    try {
      await ref.read(friendsControllerProvider.notifier).sendRequest(userId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Friend request sent to $name')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send request: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingAsync = ref.watch(pendingRequestsControllerProvider);
    final cardGradient = Theme.of(context).extension<AppGradientTheme>()?.cardGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final bgGradient = Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final outlineColor = Theme.of(context).extension<AppGradientTheme>()?.cardOutlineColor ??
        Colors.white24;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final titleColor = Theme.of(context).colorScheme.secondary;

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20,
        left: 20,
        right: 20,
      ),
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        gradient: bgGradient,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(color: outlineColor, width: 1),
          left: BorderSide(color: outlineColor, width: 0.5),
          right: BorderSide(color: outlineColor, width: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: titleColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Add Friends & Requests",
                style: TextStyle(color: titleColor, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.close, color: titleColor.withValues(alpha: 0.7)),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Search input
          TextField(
            controller: _searchController,
            style: TextStyle(color: titleColor),
            decoration: InputDecoration(
              hintText: "Search users by username or email...",
              hintStyle: TextStyle(color: titleColor.withValues(alpha: 0.5)),
              prefixIcon: Icon(Icons.search, color: titleColor.withValues(alpha: 0.7)),
              suffixIcon: IconButton(
                icon: Icon(Icons.send, color: secondaryColor),
                onPressed: () => _performSearch(_searchController.text),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: outlineColor),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: secondaryColor),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onSubmitted: _performSearch,
          ),
          const SizedBox(height: 16),

          // Main content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Search Results Section
                  if (_isSearching)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (_searchError != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        "Error searching: $_searchError",
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    )
                  else if (_searchResults.isNotEmpty) ...[
                    Text(
                      "Search Results",
                      style: TextStyle(color: titleColor.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final user = _searchResults[index];
                        final uId = user['id'] as int;
                        final uName = user['name'] as String;
                        final uEmail = user['email'] as String;

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: outlineColor, width: 0.5),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: cardGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: primaryColor.withValues(alpha: 0.2),
                                child: Text(uName[0].toUpperCase(), style: TextStyle(color: primaryColor)),
                              ),
                              title: Text(uName, style: TextStyle(color: cardTextColor, fontWeight: FontWeight.bold)),
                              subtitle: Text(uEmail, style: TextStyle(color: cardSubtextColor)),
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                                onPressed: () => _sendRequest(uId, uName),
                                child: const Text("Request", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Pending Requests Section
                  pendingAsync.when(
                    data: (requests) {
                      if (requests.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text(
                              "No pending friend requests.",
                              style: TextStyle(color: titleColor.withValues(alpha: 0.6)),
                            ),
                          ),
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            "Pending Friend Requests",
                            style: TextStyle(color: titleColor.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: requests.length,
                            itemBuilder: (context, index) {
                              final req = requests[index];
                              final friendshipId = req['id'] as int;
                              final sender = req['sender'] as Map<String, dynamic>;
                              final senderName = sender['name'] as String;
                              final senderEmail = sender['email'] as String;

                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(color: outlineColor, width: 0.5),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: cardGradient,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: secondaryColor.withValues(alpha: 0.2),
                                      child: Text(senderName[0].toUpperCase(), style: TextStyle(color: secondaryColor)),
                                    ),
                                    title: Text(senderName, style: TextStyle(color: cardTextColor, fontWeight: FontWeight.bold)),
                                    subtitle: Text(senderEmail, style: TextStyle(color: cardSubtextColor)),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.check_circle, color: Colors.greenAccent),
                                          onPressed: () => ref
                                              .read(pendingRequestsControllerProvider.notifier)
                                              .acceptRequest(friendshipId),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.cancel, color: Colors.redAccent),
                                          onPressed: () => ref
                                              .read(pendingRequestsControllerProvider.notifier)
                                              .declineRequest(friendshipId),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (err, __) => Text("Error loading requests: $err", style: const TextStyle(color: Colors.redAccent)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
