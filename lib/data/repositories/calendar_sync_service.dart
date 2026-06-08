import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:useful_app/data/api_service.dart';
import 'package:useful_app/data/local/app_database.dart';

class CalendarSyncService {
  final ApiService _apiService;
  final AppDatabase _db;

  CalendarSyncService(this._apiService, this._db);

  // 🔄 1. Refresh the local Cache (Call this on app startup or pull-to-refresh)
  Future<void> syncFromServer(String token) async {
    try {
      final data = await _apiService.getUnifiedCalendar(token);

      final rawEvents = data['events'] as List<dynamic>;
      final rawTasks = data['tasks'] as List<dynamic>;

      // Map API list to Drift companion objects
      final List<LocalEvent> processedEvents = rawEvents.map((e) {
        return LocalEvent(
          id: e['id'],
          title: e['title'],
          description: e['description'],
          date: DateTime.parse(e['date']),
          organizationId: e['organization_id'],
        );
      }).toList();

      final List<LocalTask> processedTasks = rawTasks.map((t) {
        return LocalTask(
          id: t['id'],
          title: t['title'],
          description: t['description'],
          startDateTime: DateTime.parse(t['start_date_time']),
          duration: (t['duration'] as num).toDouble(),
          type: t['type'],
          organizationId: t['organization_id'],
        );
      }).toList();

      // Overwrite local SQLite tables with fresh data
      await _db.saveEvents(processedEvents);
      await _db.saveTasks(processedTasks);

      debugPrint('💾 [DRIFT] Local cache successfully synchronized.');
    } catch (e) {
      debugPrint('⚠️ [SYNC FAILED] Serving purely from offline cache: $e');
      // Let it fail silently or rethrow depending on your UI preference
    }
  }

  // ➕ 2. Create a Task (Online Req -> Local Sync)
  Future<void> createTask(
    String token,
    String title,
    String? description,
    DateTime start,
    double duration,
  ) async {
    final payload = jsonEncode({
      'title': title,
      'description': description,
      'start': start
          .toIso8601String()
          .replaceFirst('T', ' ')
          .substring(0, 19), // Format to Y-m-d H:i:s
      'duration': duration,
    });

    // executeRaw throws an exception if offline, stopping execution before mutating cache
    final response = await _apiService.executeRaw(
      endpoint: '/tasks',
      method: 'POST',
      payload: payload,
      token: token,
    );

    if (response.statusCode == 201) {
      final decoded = jsonDecode(response.body);
      final serverTask = decoded['task'];

      // Inject directly into local SQLite so reading views update instantly
      await _db
          .into(_db.localTasks)
          .insertOnConflictUpdate(
            LocalTask(
              id: serverTask['id'],
              title: serverTask['title'],
              description: serverTask['description'],
              startDateTime: DateTime.parse(serverTask['start']),
              duration: (serverTask['duration'] as num).toDouble(),
              type: null,
              organizationId: null,
            ),
          );
    } else {
      throw Exception('Failed to save task to backend.');
    }
  }

  // ❌ 3. Delete a Task (Online Req -> Local Drop)
  Future<void> deleteTask(String token, int taskId) async {
    final response = await _apiService.executeRaw(
      endpoint: '/tasks/$taskId',
      method: 'DELETE',
      payload: '',
      token: token,
    );

    if (response.statusCode == 200) {
      // Remove from Drift cache
      await (_db.delete(
        _db.localTasks,
      )..where((t) => t.id.equals(taskId))).go();
    } else {
      throw Exception('Failed to delete task from backend.');
    }
  }
}
