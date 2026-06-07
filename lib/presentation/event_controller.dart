// File: lib/presentation/screens/calendar/calendar_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';
import 'package:useful_app/providers/controllers/event_controller.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventControllerProvider);

    return MainLayout(
      currentIndex: 0,
      child: eventsAsync.when(
        data: (events) => ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return ListTile(
              title: Text(
                event.title,
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                event.description ?? '',
                style: const TextStyle(color: Colors.white70),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, __) => Center(
          child: Text('Error: $err', style: const TextStyle(color: Colors.red)),
        ),
      ),
    );
  }
}
