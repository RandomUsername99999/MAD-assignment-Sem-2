import 'package:flutter/material.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Calendar X Timetable'),
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert), // The 3 dots
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              24,
            ), // Matches your rounded container
          ),
          onSelected: (value) {
            // Handle menu item selection
          },
          itemBuilder: (BuildContext context) => [
            const PopupMenuItem(value: 'settings', child: Text('Settings')),
            const PopupMenuDivider(),
            const PopupMenuItem(value: 'widgets', child: Text('Widgets')),
            const PopupMenuDivider(),
            const PopupMenuItem(
              value: 'theme',
              child: Text('Dark Theme / Light Theme Toggle'),
            ),
          ],
        ),
      ],
    );
  }
}
