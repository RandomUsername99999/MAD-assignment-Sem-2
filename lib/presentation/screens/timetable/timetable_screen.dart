import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/data/local/app_database.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/calendar_controller.dart';

class TimetableScreen extends ConsumerStatefulWidget {
  const TimetableScreen({super.key});

  @override
  ConsumerState<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends ConsumerState<TimetableScreen> {
  late DateTime _mondayOfWeek;
  int _selectedDayOffset = 0; // 0 = Mon, 1 = Tue, ..., 6 = Sun

  final List<String> _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    // Calculate Monday of the current week
    _mondayOfWeek = now.subtract(Duration(days: now.weekday - 1));
    _selectedDayOffset = now.weekday - 1;
  }

  DateTime get _selectedDayDate {
    return _mondayOfWeek.add(Duration(days: _selectedDayOffset));
  }

  List<LocalTask> _getTasksForDay(List<LocalTask> tasks, DateTime date) {
    return tasks.where((t) {
      final start = t.startDateTime;
      return start.year == date.year && start.month == date.month && start.day == date.day;
    }).toList()
      ..sort((a, b) => a.startDateTime.compareTo(b.startDateTime));
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(calendarTasksStreamProvider);
    final cardGradient = Theme.of(context).extension<AppGradientTheme>()?.cardGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final outlineColor = Theme.of(context).extension<AppGradientTheme>()?.cardOutlineColor ??
        Colors.white24;
    final accentColor = cardGradient.colors.first;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final titleColor = Theme.of(context).colorScheme.secondary;

    return MainLayout(
      currentIndex: 1,
      child: tasksAsync.when(
        data: (tasks) {
          final dayTasks = _getTasksForDay(tasks, _selectedDayDate);

          return Column(
            children: [
              // Week navigation header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios, color: titleColor, size: 16),
                      onPressed: () {
                        setState(() {
                          _mondayOfWeek = _mondayOfWeek.subtract(const Duration(days: 7));
                        });
                      },
                    ),
                    Text(
                      "Week of ${_mondayOfWeek.day}/${_mondayOfWeek.month}/${_mondayOfWeek.year}",
                      style: TextStyle(color: titleColor, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_forward_ios, color: titleColor, size: 16),
                      onPressed: () {
                        setState(() {
                          _mondayOfWeek = _mondayOfWeek.add(const Duration(days: 7));
                        });
                      },
                    ),
                  ],
                ),
              ),

              // Weekday selectors
              Container(
                height: 75,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final dayDate = _mondayOfWeek.add(Duration(days: index));
                    final isSelected = _selectedDayOffset == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDayOffset = index;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: isSelected ? Theme.of(context).colorScheme.primary : Colors.black38,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? Colors.transparent : outlineColor,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _weekdays[index],
                                style: TextStyle(
                                  color: isSelected ? titleColor : Colors.white70,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${dayDate.day}",
                                style: TextStyle(
                                  color: isSelected ? titleColor : Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),

              // Timetable Timeline View
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: cardGradient,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: outlineColor),
                  ),
                  child: dayTasks.isEmpty
                      ? Center(
                          child: Text(
                            "No tasks or lectures scheduled for this day.",
                            style: TextStyle(color: cardSubtextColor),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: dayTasks.length,
                          itemBuilder: (context, index) {
                            final task = dayTasks[index];
                            final startHour = task.startDateTime.hour;
                            final startMin = task.startDateTime.minute.toString().padLeft(2, '0');
                            final timeLabel = "$startHour:$startMin";

                            final endDateTime = task.startDateTime.add(Duration(minutes: (task.duration * 60).toInt()));
                            final endHour = endDateTime.hour;
                            final endMin = endDateTime.minute.toString().padLeft(2, '0');
                            final endTimeLabel = "$endHour:$endMin";

                            return IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Time Indicator
                                  SizedBox(
                                    width: 60,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          timeLabel,
                                          style: TextStyle(
                                            color: cardTextColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                        ),
                                        Text(
                                          endTimeLabel,
                                          style: TextStyle(
                                            color: cardSubtextColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Timeline line
                                  Column(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).colorScheme.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          width: 2,
                                          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 16),

                                  // Timetable Card
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: outlineColor.withValues(alpha: 0.2)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task.title,
                                            style: TextStyle(
                                              color: cardTextColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            task.description ?? 'No details provided.',
                                            style: TextStyle(
                                              color: cardSubtextColor,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Icon(Icons.schedule, size: 12, color: accentColor),
                                              const SizedBox(width: 4),
                                              Text(
                                                "${task.duration} Hours duration",
                                                style: TextStyle(color: accentColor, fontSize: 11),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, st) => Center(child: Text("Error loading timetable: $err", style: const TextStyle(color: Colors.red))),
      ),
    );
  }
}
