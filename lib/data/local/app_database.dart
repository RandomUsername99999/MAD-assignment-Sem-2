import 'package:drift/drift.dart';
import 'package:useful_app/data/local/json_converter.dart';

part 'app_database.g.dart';

// 1. TASKS
class DriftTasks extends Table {
  TextColumn get clientUuid => text()(); // Local unique identifier
  IntColumn get id => integer().nullable()(); // Null until synced with Laravel
  TextColumn get title => text()();
  TextColumn get desc => text()();
  DateTimeColumn get day => dateTime()();

  @override
  Set<Column> get primaryKey => {clientUuid};
}

// 2. EVENTS
class DriftEvents extends Table {
  TextColumn get clientUuid => text()();
  IntColumn get id => integer().nullable()();
  DateTimeColumn get start => dateTime()();
  IntColumn get duration => integer()(); // in minutes or seconds
  TextColumn get title => text()();
  TextColumn get desc => text()();
  IntColumn get userId => integer()();

  @override
  Set<Column> get primaryKey => {clientUuid};
}

// 3. ORGANIZATIONS (Cannot be created offline, so standard ID is fine)
class DriftOrganizations extends Table {
  IntColumn get id => integer()();
  IntColumn get userId => integer()();
  BoolColumn get ifJoined => boolean()();
  TextColumn get role => text()();
  TextColumn get desc => text()();
  TextColumn get title => text()();

  // Storing complex nested data as JSON text strings
  TextColumn get rooms => text().map(const ListConverter())();
  TextColumn get events => text().map(const ListConverter())();
  TextColumn get tasks => text().map(const ListConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

// 4. FRIENDS (Cannot be created offline)
class DriftFriends extends Table {
  TextColumn get friendUsername => text()();
  TextColumn get msgs => text().map(const ListConverter())();

  @override
  Set<Column> get primaryKey => {friendUsername};
}

// 5. THE SYNC QUEUE (The core engine for offline tracking)
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get endpoint => text()(); // e.g., '/api/tasks'
  TextColumn get method => text()(); // 'POST', 'PUT', 'DELETE'
  TextColumn get body => text()(); // The JSON payload payload string
  DateTimeColumn get createdAt => dateTime()();
}

@DriftDatabase(
  tables: [
    DriftTasks,
    DriftEvents,
    DriftOrganizations,
    DriftFriends,
    SyncQueue,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;
}
