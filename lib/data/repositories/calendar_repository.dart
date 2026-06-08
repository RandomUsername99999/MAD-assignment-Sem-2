import 'dart:convert';
import '../local/app_database.dart';
import '../api_service.dart';

class CalendarRepository {
  final AppDatabase _db;
  final ApiService _api;

  CalendarRepository(this._db, this._api);

  // 🔄 Fetch all items from API and overwrite local Drift tables
  Future<void> syncFromServer(String token) async {
    final data = await _api.getUnifiedCalendar(token);

    final rawEvents = data['events'] as List<dynamic>;
    final rawTasks = data['tasks'] as List<dynamic>;

    final List<LocalEvent> processedEvents = rawEvents
        .map(
          (e) => LocalEvent(
            id: e['id'],
            title: e['title'],
            description: e['description'],
            date: DateTime.parse(e['date']),
            organizationId: e['organization_id'],
          ),
        )
        .toList();

    final List<LocalTask> processedTasks = rawTasks
        .map(
          (t) => LocalTask(
            id: t['id'],
            title: t['title'],
            description: t['description'],
            startDateTime: DateTime.parse(t['start_date_time']),
            duration: (t['duration'] as num).toDouble(),
            type: t['type'],
            organizationId: t['organization_id'],
          ),
        )
        .toList();

    await _db.saveEvents(processedEvents);
    await _db.saveTasks(processedTasks);
  }

  // ➕ Create a Task Online -> Cache Locally on Success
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
      'start': start.toIso8601String().replaceFirst('T', ' ').substring(0, 19),
      'duration': duration,
    });

    final response = await _api.executeRaw(
      endpoint: '/tasks',
      method: 'POST',
      payload: payload,
      token: token,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final serverTask = decoded is Map ? (decoded['task'] ?? decoded) : null;
      if (serverTask == null) {
        throw Exception('Invalid response format from server.');
      }
      await _db
          .into(_db.localTasks)
          .insertOnConflictUpdate(
            LocalTask(
              id: serverTask['id'] as int,
              title: serverTask['title'] as String,
              description: serverTask['description'] as String?,
              startDateTime: DateTime.parse(serverTask['start'] ?? serverTask['start_date_time']),
              duration: (serverTask['duration'] as num).toDouble(),
              type: null,
              organizationId: null,
            ),
          );
    } else {
      final message = _parseErrorMessage(response);
      throw Exception(message);
    }
  }

  // ➕ Create an Event Online -> Cache Locally on Success
  Future<void> createEvent(
    String token,
    String title,
    String? description,
    DateTime date,
  ) async {
    final payload = jsonEncode({
      'title': title,
      'description': description,
      'date': date.toIso8601String().split('T')[0],
    });

    final response = await _api.executeRaw(
      endpoint: '/events',
      method: 'POST',
      payload: payload,
      token: token,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final serverEvent = decoded is Map ? (decoded['event'] ?? decoded) : null;
      if (serverEvent == null) {
        throw Exception('Invalid response format from server.');
      }
      await _db
          .into(_db.localEvents)
          .insertOnConflictUpdate(
            LocalEvent(
              id: serverEvent['id'] as int,
              title: serverEvent['title'] as String,
              description: serverEvent['description'] as String?,
              date: DateTime.parse(serverEvent['date']),
              organizationId: null,
            ),
          );
    } else {
      final message = _parseErrorMessage(response);
      throw Exception(message);
    }
  }

  String _parseErrorMessage(dynamic response) {
    try {
      final body = jsonDecode(response.body);
      if (body['errors'] != null && body['errors'] is Map) {
        final Map<String, dynamic> errors = body['errors'];
        if (errors.values.isNotEmpty) {
          final firstErrorList = errors.values.first;
          if (firstErrorList is List && firstErrorList.isNotEmpty) {
            return firstErrorList.first.toString();
          }
        }
      }
      return body['message'] ?? 'Request failed with status ${response.statusCode}';
    } catch (_) {
      return 'Request failed with status ${response.statusCode}';
    }
  }

  // ❌ Delete a Task Online -> Drop Locally
  Future<void> deleteTask(String token, int taskId) async {
    final response = await _api.executeRaw(
      endpoint: '/tasks/$taskId',
      method: 'DELETE',
      payload: '',
      token: token,
    );

    if (response.statusCode == 200) {
      await (_db.delete(_db.localTasks)..where((t) => t.id.equals(taskId))).go();
    } else {
      throw Exception('Failed to delete task from backend.');
    }
  }

  // ❌ Delete an Event Online -> Drop Locally
  Future<void> deleteEvent(String token, int eventId) async {
    final response = await _api.executeRaw(
      endpoint: '/events/$eventId',
      method: 'DELETE',
      payload: '',
      token: token,
    );

    if (response.statusCode == 200) {
      await (_db.delete(_db.localEvents)..where((e) => e.id.equals(eventId))).go();
    } else {
      throw Exception('Failed to delete event from backend.');
    }
  }
}
