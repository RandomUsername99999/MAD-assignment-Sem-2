import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/friends_controller.dart';
import 'package:useful_app/presentation/screens/friends/widgets/friend_request_sheet.dart';
import 'chat_screen.dart';

class FriendScreen extends ConsumerWidget {
  const FriendScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final friendsAsync = ref.watch(friendsControllerProvider);
    final cardGradient = Theme.of(context).extension<AppGradientTheme>()?.cardGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final outlineColor = Theme.of(context).extension<AppGradientTheme>()?.cardOutlineColor ??
        Colors.white24;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final titleColor = Theme.of(context).colorScheme.secondary;

    return MainLayout(
      currentIndex: 2,
      child: RefreshIndicator(
        onRefresh: () => ref.read(friendsControllerProvider.notifier).refreshFriends(),
        color: Theme.of(context).colorScheme.primary,
        child: friendsAsync.when(
          data: (friends) {
            if (friends.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "No friends found yet.",
                      style: TextStyle(color: titleColor.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      icon: Icon(Icons.person_add, size: 16, color: Theme.of(context).colorScheme.primary),
                      label: Text(
                        "Add Friends / Requests",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.secondary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => const FriendRequestSheet(),
                        );
                      },
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Your Friends",
                        style: TextStyle(color: titleColor, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.person_add, size: 16, color: Theme.of(context).colorScheme.primary),
                        label: Text(
                          "Add Friend",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.secondary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => const FriendRequestSheet(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: friends.length,
                    itemBuilder: (context, index) {
                      final friend = friends[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: outlineColor, width: 0.5),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: cardGradient,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                              child: Text(
                                friend.name[0].toUpperCase(),
                                style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),
                              ),
                            ),
                            title: Text(
                              friend.name,
                              style: TextStyle(
                                color: cardTextColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              friend.email,
                              style: TextStyle(color: cardSubtextColor),
                            ),
                            trailing: Icon(Icons.chat_bubble_outline, color: Theme.of(context).colorScheme.secondary),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(friend: friend),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, __) => Center(
            child: Text('Error loading friends: $err', style: const TextStyle(color: Colors.red)),
          ),
        ),
      ),
    );
  }
}
