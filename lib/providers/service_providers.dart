import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:useful_app/data/api_service.dart';
import 'package:useful_app/data/repositories/calendar_repository.dart';
import 'package:useful_app/data/storage_service.dart';
import 'package:useful_app/data/local/app_database.dart';

part 'service_providers.g.dart';

@riverpod
ApiService apiService(Ref ref) {
  return ApiService();
}

@riverpod
StorageService storageService(Ref ref) {
  return StorageService();
}

@riverpod
AppDatabase localDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
}

@riverpod
CalendarRepository calendarRepository(CalendarRepositoryRef ref) {
  final db = ref.watch(localDatabaseProvider);
  final api = ref.watch(apiServiceProvider);
  return CalendarRepository(db, api);
}
