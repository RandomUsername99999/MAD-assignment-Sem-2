import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

// 1. Local Events Table
class LocalEvents extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get date => dateTime()();
  IntColumn get organizationId =>
      integer().nullable()(); // Nullable means it's personal

  @override
  Set<Column> get primaryKey => {id};
}

// 2. Local Tasks Table
class LocalTasks extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get startDateTime =>
      dateTime()(); // Combined date + time/start
  RealColumn get duration => real()();
  TextColumn get type =>
      text().nullable()(); // daily, weekly, monthly (for org tasks)
  IntColumn get organizationId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 3. Database class
@DriftDatabase(tables: [LocalEvents, LocalTasks])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Cache Operations
  Future<void> saveEvents(List<LocalEvent> events) async {
    await batch((batch) {
      batch.insertAll(localEvents, events, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> saveTasks(List<LocalTask> tasks) async {
    await batch((batch) {
      batch.insertAll(localTasks, tasks, mode: InsertMode.insertOrReplace);
    });
  }

  Future<List<LocalEvent>> getAllEvents() => select(localEvents).get();
  Future<List<LocalTask>> getAllTasks() => select(localTasks).get();

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'useful_app_database');
  }
}
