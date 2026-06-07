import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 1. Added Riverpod Import
import 'package:useful_app/presentation/screens/main_layout/widgets/navigation_bar.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/theme_controller.dart'; // 2. Added Theme Controller Import

// 3. Changed from StatefulWidget to ConsumerStatefulWidget
class MyHomeScreen extends ConsumerStatefulWidget {
  const MyHomeScreen({super.key});

  @override
  ConsumerState<MyHomeScreen> createState() => _MyHomeScreenState();
}

// 4. Changed from State to ConsumerState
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
    final themeState = ref.watch(themeControllerProvider);
    final isCurrentlyDark =
        themeState.themeMode == ThemeMode.dark ||
        (themeState.themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar X Timetable'),

        // 1. Injects the gradient layer
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: Theme.of(
              context,
            ).extension<AppGradientTheme>()!.cardGradient,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,

        // 2. Adds the thick black bottom outline
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(
            4.0,
          ), // Set to the thickness of your border
          child: Container(
            color: Colors.black, // The outline color
            height: 4.0, // Adjust this value to make it thicker/thinner
          ),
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
            gradient: Theme.of(
              context,
            ).extension<AppGradientTheme>()!.bgGradient,
          ),
          child: _pages[_currentIndex],
        ),
      ),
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
