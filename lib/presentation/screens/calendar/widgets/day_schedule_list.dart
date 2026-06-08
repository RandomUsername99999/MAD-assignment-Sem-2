import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/data/local/app_database.dart';
import 'package:useful_app/providers/controllers/calendar_controller.dart';
import 'package:useful_app/providers/service_providers.dart';

class DayScheduleList extends ConsumerWidget {
  final List<dynamic> items;
  final DateTime selectedDay;
  final LinearGradient cardGradient;
  final Color outlineColor;

  const DayScheduleList({
    super.key,
    required this.items,
    required this.selectedDay,
    required this.cardGradient,
    required this.outlineColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final titleColor = Theme.of(context).colorScheme.secondary;

    if (items.isEmpty) {
      return Center(
        child: Text(
          "No events or tasks scheduled for this day.",
          style: TextStyle(color: titleColor.withValues(alpha: 0.5)),
        ),
      );
    }

    final accentColor = cardGradient.colors.first;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        if (item is LocalEvent) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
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
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.event, color: accentColor),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: cardTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  item.description ?? 'No description',
                  style: TextStyle(color: cardSubtextColor),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Event',
                        style: TextStyle(
                          color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () async {
                        try {
                          final token = await ref.read(storageServiceProvider).getToken() ?? '';
                          await ref
                              .read(calendarControllerProvider.notifier)
                              .handleDeleteEvent(token: token, eventId: item.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Event deleted successfully')),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to delete: $e')),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (item is LocalTask) {
          final timeString =
              "${item.startDateTime.hour.toString().padLeft(2, '0')}:${item.startDateTime.minute.toString().padLeft(2, '0')}";
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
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
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: secondaryColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.task_alt, color: secondaryColor),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: cardTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "${item.description ?? 'No description'}\nTime: $timeString | Duration: ${item.duration}h",
                  style: TextStyle(color: cardSubtextColor),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Task',
                        style: TextStyle(
                          color: Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () async {
                        try {
                          final token = await ref.read(storageServiceProvider).getToken() ?? '';
                          await ref
                              .read(calendarControllerProvider.notifier)
                              .handleDeleteTask(token: token, taskId: item.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Task deleted successfully')),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to delete: $e')),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
