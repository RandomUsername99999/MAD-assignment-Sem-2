// File: lib/presentation/screens/settings/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/auth_controller.dart';
import 'package:useful_app/providers/controllers/theme_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeControllerProvider);
    final themeNotifier = ref.read(themeControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient:
                Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
                const LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient:
              Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
              const LinearGradient(colors: [Colors.blue, Colors.purple]),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // --- THEME SELECTOR BLOCK SECTION ---
            const Padding(
              padding: EdgeInsets.only(left: 4.0, bottom: 8.0, top: 8.0),
              child: Text(
                'APPEARANCE',
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    // Light Mode Option
                    RadioListTile<ThemeSetting>(
                      value: ThemeSetting.light,
                      groupValue: themeState.themeSetting,
                      onChanged: (ThemeSetting? value) {
                        if (value != null) {
                          themeNotifier.updateThemeSetting(value);
                        }
                      },
                      title: const Text(
                        'Light Mode',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text('Force clear light visuals'),
                      secondary: Icon(
                        Icons.light_mode,
                        color: themeState.themeSetting == ThemeSetting.light
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                    ),

                    // Dark Mode Option
                    RadioListTile<ThemeSetting>(
                      value: ThemeSetting.dark,
                      groupValue: themeState.themeSetting,
                      onChanged: (ThemeSetting? value) {
                        if (value != null) {
                          themeNotifier.updateThemeSetting(value);
                        }
                      },
                      title: const Text(
                        'Dark Mode',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text('Force comfortable dark visuals'),
                      secondary: Icon(
                        Icons.dark_mode,
                        color: themeState.themeSetting == ThemeSetting.dark
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                    ),

                    // Device System Option
                    RadioListTile<ThemeSetting>(
                      value: ThemeSetting.device,
                      groupValue: themeState.themeSetting,
                      onChanged: (ThemeSetting? value) {
                        if (value != null) {
                          themeNotifier.updateThemeSetting(value);
                        }
                      },
                      title: const Text(
                        'Device System',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Follow standard phone system configurations',
                      ),
                      secondary: Icon(
                        Icons.brightness_auto,
                        color: themeState.themeSetting == ThemeSetting.device
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                    ),

                    // Light Sensor Option
                    RadioListTile<ThemeSetting>(
                      value: ThemeSetting.auto,
                      groupValue: themeState.themeSetting,
                      onChanged: (ThemeSetting? value) {
                        if (value != null) {
                          themeNotifier.updateThemeSetting(value);
                        }
                      },
                      title: const Text(
                        'Auto (Sensor)',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Dynamically adjust using ambient light sensor',
                      ),
                      secondary: Icon(
                        Icons.sensors,
                        color: themeState.themeSetting == ThemeSetting.auto
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- ACCOUNT / SECURITY SECTION ---
            const Padding(
              padding: EdgeInsets.only(left: 4.0, bottom: 8.0),
              child: Text(
                'ACCOUNT',
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Log Out',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: const Text('Sign out of your account'),
                onTap: () async {
                  await ref.read(authControllerProvider.notifier).logout();
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/',
                      (route) => false,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
