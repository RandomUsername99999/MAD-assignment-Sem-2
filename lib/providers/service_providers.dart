import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:useful_app/data/api_service.dart';
import 'package:useful_app/data/storage_service.dart';

part 'service_providers.g.dart';

@riverpod
ApiService apiService(Ref ref) {
  return ApiService();
}

@riverpod
StorageService storageService(Ref ref) {
  return StorageService();
}
