import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/main_layout/widgets/navigation_bar.dart'; // Ensure this points to MainNavigationBar
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/theme_controller.dart';

// Changed to ConsumerStatefulWidget to handle Riverpod + tab state cleanly
class MyHomeScreen extends ConsumerStatefulWidget {
  const MyHomeScreen({super.key});

  @override
  ConsumerState<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends ConsumerState<MyHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text('Home / Calendar Page')),
    const Center(child: Text('Timetable Page')),
    const Center(child: Text('Friends / Chat Page')),
    const Center(child: Text('Bookings / Organization Page')),
    const Center(child: Text('Profile Page')),
  ];

  @override
  Widget build(BuildContext context) {
    // Watch your theme state for the dynamic light/dark toggle action
    final themeState = ref.watch(themeControllerProvider);

    final isCurrentlyDark =
        themeState.themeMode == ThemeMode.dark ||
        (themeState.themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar X Timetable'),

        // Adds your theme extension gradient to the appbar background
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient:
                Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
                const LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,

        // Adds the thick black framing outline beneath the AppBar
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
            onSelected: (value) {
              if (value == 'theme') {
                final nextSetting = isCurrentlyDark
                    ? ThemeSetting.light
                    : ThemeSetting.dark;
                ref
                    .read(themeControllerProvider.notifier)
                    .updateThemeSetting(nextSetting);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'settings', child: Text('Settings')),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'widgets', child: Text('Widgets')),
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
          child: _pages[_currentIndex],
        ),
      ),

      // Cleaned up! We pass state to MainNavigationBar, which handles icons and layout math internally
      bottomNavigationBar: SafeArea(
        child: MainNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
