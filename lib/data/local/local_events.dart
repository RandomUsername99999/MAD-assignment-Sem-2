// File: lib/data/local/app_database.dart
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'local_events.g.dart';

class LocalEvents extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class OfflineSyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get endpoint => text()(); // e.g., '/events' or '/events/123'
  TextColumn get method => text()(); // 'POST', 'PUT', 'DELETE'
  TextColumn get payload => text()(); // JSON body serialized string
  DateTimeColumn get createdAt => dateTime()();
}

@DriftDatabase(tables: [LocalEvents, OfflineSyncQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'useful_app_database');
  }
}
