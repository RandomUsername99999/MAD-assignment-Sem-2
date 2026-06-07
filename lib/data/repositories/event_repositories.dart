import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:useful_app/data/local/app_database.dart';
import 'package:useful_app/data/models/event_model.dart';
import 'package:useful_app/data/api_service.dart';

class EventRepository {
  final AppDatabase _db;
  final ApiService _api;

  EventRepository(this._db, this._api);

  Stream<List<EventModel>> watchLocalEvents() {
    return _db.select(_db.driftEvents).watch().map((rows) {
      return rows
          .map(
            (row) => EventModel(
              id: row.clientUuid,
              title: row.title,
              description: row.desc,
              updatedAt: row.start,
            ),
          )
          .toList();
    });
  }

  Future<void> refreshRemoteEvents(String authToken) async {
    try {
      final rawData = await _api.getEvents(authToken);
      final remoteEvents = rawData
          .map((json) => EventModel.fromJson(json))
          .toList();

      await _db.batch((batch) {
        for (final event in remoteEvents) {
          batch.insert(
            _db.driftEvents,
            DriftEventsCompanion.insert(
              clientUuid: event.id,
              title: event.title,
              desc: event.description ?? '',
              start: event.updatedAt,
              duration: 0,
              userId: 0,
            ),
            mode: InsertMode.insertOrReplace,
          );
        }
      });
    } catch (_) {}
  }

  Future<void> createEvent(EventModel event, String authToken) async {
    await _db
        .into(_db.driftEvents)
        .insert(
          DriftEventsCompanion.insert(
            clientUuid: event.id,
            title: event.title,
            desc: event.description ?? '',
            start: event.updatedAt,
            duration: 0,
            userId: 0,
          ),
          mode: InsertMode.insertOrReplace,
        );

    final payloadString = jsonEncode(event.toJson());

    try {
      final response = await _api.executeRaw(
        endpoint: '/events',
        method: 'POST',
        payload: payloadString,
        token: authToken,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Server rejected request');
      }
    } catch (_) {
      await _db
          .into(_db.syncQueue)
          .insert(
            SyncQueueCompanion.insert(
              endpoint: '/events',
              method: 'POST',
              body: payloadString,
              createdAt: DateTime.now(),
            ),
          );
    }
  }

  Future<void> processSyncQueue(String authToken) async {
    final pendingItems = await _db.select(_db.syncQueue).get();
    if (pendingItems.isEmpty) return;

    for (final item in pendingItems) {
      try {
        final response = await _api.executeRaw(
          endpoint: item.endpoint,
          method: item.method,
          payload: item.body,
          token: authToken,
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          await (_db.delete(
            _db.syncQueue,
          )..where((t) => t.id.equals(item.id))).go();
        }
      } catch (_) {
        break;
      }
    }
  }
}
