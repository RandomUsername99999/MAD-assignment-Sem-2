import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/local/app_database.dart';
import '../service_providers.dart'; // Point to your providers file

part 'calendar_controller.g.dart';

// Stream of local database events for UI subscription
@riverpod
Stream<List<LocalEvent>> calendarEventsStream(CalendarEventsStreamRef ref) {
  final db = ref.watch(localDatabaseProvider);
  return db.select(db.localEvents).watch();
}

// Stream of local database tasks for UI subscription
@riverpod
Stream<List<LocalTask>> calendarTasksStream(CalendarTasksStreamRef ref) {
  final db = ref.watch(localDatabaseProvider);
  return db.select(db.localTasks).watch();
}

// UI State Controller
@riverpod
class CalendarController extends _$CalendarController {
  @override
  FutureOr<void> build() async {
    return;
  }

  // Called via pull-to-refresh or on screen load
  Future<void> handleSync(String token) async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(calendarRepositoryProvider);
      await repo.syncFromServer(token);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // Called when submitting a task creation form
  Future<void> handleAddTask({
    required String token,
    required String title,
    String? description,
    required DateTime start,
    required double duration,
  }) async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(calendarRepositoryProvider);
      await repo.createTask(token, title, description, start, duration);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // Called when submitting an event creation form
  Future<void> handleAddEvent({
    required String token,
    required String title,
    String? description,
    required DateTime date,
  }) async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(calendarRepositoryProvider);
      await repo.createEvent(token, title, description, date);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // Called when deleting a task
  Future<void> handleDeleteTask({
    required String token,
    required int taskId,
  }) async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(calendarRepositoryProvider);
      await repo.deleteTask(token, taskId);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // Called when deleting an event
  Future<void> handleDeleteEvent({
    required String token,
    required int eventId,
  }) async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(calendarRepositoryProvider);
      await repo.deleteEvent(token, eventId);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }
}
