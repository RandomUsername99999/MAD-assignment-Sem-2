// File: lib/presentation/screens/main_layout/main_layout.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/main_layout/widgets/navigation_bar.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/theme_controller.dart';
// Import your auth controller here
import 'package:useful_app/providers/controllers/auth_controller.dart';

class MainLayout extends ConsumerWidget {
  final Widget child;
  final int currentIndex;
  final Widget? floatingActionButton;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentIndex,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeControllerProvider);

    final isCurrentlyDark =
        themeState.themeMode == ThemeMode.dark ||
        (themeState.themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    final List<String> routes = [
      '/home',
      '/timetable',
      '/friend',
      '/organization',
      '/profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar X Timetable'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient:
                Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
                const LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(color: Colors.black, height: 4.0),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            onSelected: (value) async {
              if (value == 'settings') {
                // Navigates to settings on top of the layout stack
                Navigator.pushNamed(context, '/settings');
              } else if (value == 'theme') {
                final nextSetting = isCurrentlyDark
                    ? ThemeSetting.light
                    : ThemeSetting.dark;
                ref
                    .read(themeControllerProvider.notifier)
                    .updateThemeSetting(nextSetting);
              } else if (value == 'logout') {
                // Triggers your Riverpod auth controller to sign out
                // Assuming your notifier has a logout/signOut method:
                await ref.read(authControllerProvider.notifier).logout();

                if (context.mounted) {
                  // Resets route stack back to the AuthGate loop
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                }
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'settings', child: Text("Settings")),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'theme',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(isCurrentlyDark ? 'Light Mode' : 'Dark Mode'),
                    Icon(
                      isCurrentlyDark ? Icons.light_mode : Icons.dark_mode,
                      color: isCurrentlyDark ? Colors.amber : Colors.blueGrey,
                      size: 20,
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              // Added Logout option directly to the AppBar actions menu
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red, size: 20),
                    SizedBox(width: 8),
                    Text("Logout", style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: BoxDecoration(
            gradient:
                Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
                const LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
          child: child,
        ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: SafeArea(
        child: MainNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            if (index != currentIndex) {
              Navigator.pushReplacementNamed(context, routes[index]);
            }
          },
        ),
      ),
    );
  }
}
