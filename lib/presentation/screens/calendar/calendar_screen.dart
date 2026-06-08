import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:useful_app/presentation/screens/main_layout/main_layout.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/calendar_controller.dart';
import 'package:useful_app/providers/service_providers.dart';
import 'widgets/day_schedule_list.dart';
import 'widgets/add_item_sheet.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _triggerSync();
    });
  }

  Future<void> _triggerSync() async {
    final token = await ref.read(storageServiceProvider).getToken();
    if (token != null && token.isNotEmpty) {
      ref.read(calendarControllerProvider.notifier).handleSync(token).catchError((err) {
        debugPrint('Sync failed: $err');
      });
    }
  }

  List<dynamic> _getItemsForDay(DateTime day, List<dynamic> events, List<dynamic> tasks) {
    final dayEvents = events.where((e) => isSameDay(e.date, day)).toList();
    final dayTasks = tasks.where((t) => isSameDay(t.startDateTime, day)).toList();
    return [...dayEvents, ...dayTasks];
  }

  void _showAddItemSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddItemSheet(selectedDay: _selectedDay ?? _focusedDay),
    );
  }

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(calendarEventsStreamProvider);
    final tasksAsync = ref.watch(calendarTasksStreamProvider);

    final cardGradient = Theme.of(context).extension<AppGradientTheme>()?.cardGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final outlineColor = Theme.of(context).extension<AppGradientTheme>()?.cardOutlineColor ??
        Colors.white24;
    final accentColor = cardGradient.colors.first;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final cardMutedTextColor = isDark ? Colors.white30 : Colors.black38;
    final titleColor = Theme.of(context).colorScheme.secondary;

    return MainLayout(
      currentIndex: 0,
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddItemSheet,
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: Icon(Icons.add, color: Theme.of(context).colorScheme.primary),
      ),
      child: RefreshIndicator(
        onRefresh: _triggerSync,
        color: Theme.of(context).colorScheme.primary,
        child: eventsAsync.when(
          data: (events) {
            return tasksAsync.when(
              data: (tasks) {
                final selectedDayItems = _getItemsForDay(_selectedDay ?? _focusedDay, events, tasks);

                return Column(
                  children: [
                    // Calendar Card Container
                    Card(
                      margin: const EdgeInsets.all(12),
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: outlineColor, width: 1),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: cardGradient,
                        ),
                        child: TableCalendar<dynamic>(
                          firstDay: DateTime.utc(2020, 1, 1),
                          lastDay: DateTime.utc(2030, 12, 31),
                          focusedDay: _focusedDay,
                          calendarFormat: _calendarFormat,
                          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                          onDaySelected: (selectedDay, focusedDay) {
                            setState(() {
                              _selectedDay = selectedDay;
                              _focusedDay = focusedDay;
                            });
                          },
                          onFormatChanged: (format) {
                            if (_calendarFormat != format) {
                              setState(() {
                                _calendarFormat = format;
                              });
                            }
                          },
                          onPageChanged: (focusedDay) {
                            _focusedDay = focusedDay;
                          },
                          eventLoader: (day) => _getItemsForDay(day, events, tasks),
                          startingDayOfWeek: StartingDayOfWeek.monday,
                          calendarStyle: CalendarStyle(
                            defaultTextStyle: TextStyle(color: cardTextColor),
                            weekendTextStyle: TextStyle(color: cardSubtextColor),
                            outsideTextStyle: TextStyle(color: cardMutedTextColor),
                            todayDecoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.3),
                              shape: BoxShape.circle,
                            ),
                            selectedDecoration: BoxDecoration(
                              color: accentColor,
                              shape: BoxShape.circle,
                            ),
                            markerDecoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.8),
                              shape: BoxShape.circle,
                            ),
                            selectedTextStyle: TextStyle(
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            todayTextStyle: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                            markersMaxCount: 3,
                          ),
                          headerStyle: HeaderStyle(
                            formatButtonVisible: true,
                            titleCentered: true,
                            titleTextStyle: TextStyle(
                              color: cardTextColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            formatButtonTextStyle: TextStyle(
                              color: isDark ? Colors.black : Colors.white,
                              fontSize: 12,
                            ),
                            formatButtonDecoration: BoxDecoration(
                              color: isDark ? Colors.white : Colors.black,
                              borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                            ),
                            leftChevronIcon: Icon(Icons.chevron_left, color: cardTextColor),
                            rightChevronIcon: Icon(Icons.chevron_right, color: cardTextColor),
                          ),
                          daysOfWeekStyle: DaysOfWeekStyle(
                            weekdayStyle: TextStyle(color: cardSubtextColor, fontSize: 12),
                            weekendStyle: TextStyle(color: cardMutedTextColor, fontSize: 12),
                          ),
                        ),
                      ),
                    ),

                    // Title Header for Selected Day Items
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Schedule for ${_selectedDay?.day}/${_selectedDay?.month}/${_selectedDay?.year}",
                            style: TextStyle(
                              color: titleColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "${selectedDayItems.length} items",
                            style: TextStyle(
                              color: titleColor.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // List of Events & Tasks
                    Expanded(
                      child: DayScheduleList(
                        items: selectedDayItems,
                        selectedDay: _selectedDay ?? _focusedDay,
                        cardGradient: cardGradient,
                        outlineColor: outlineColor,
                      ),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, __) => Center(
                child: Text('Error loading tasks: $err', style: const TextStyle(color: Colors.red)),
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, __) => Center(
            child: Text('Error loading events: $err', style: const TextStyle(color: Colors.red)),
          ),
        ),
      ),
    );
  }
}
