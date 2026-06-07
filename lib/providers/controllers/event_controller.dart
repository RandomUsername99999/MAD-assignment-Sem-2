import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:useful_app/data/models/event_model.dart';
import 'package:useful_app/data/repositories/event_repositories.dart';
import 'package:useful_app/providers/controllers/auth_controller.dart';
import 'package:useful_app/providers/service_providers.dart';

part 'event_controller.g.dart';

@riverpod
class EventController extends _$EventController {
  late final EventRepository _repository;
  String? _token;

  @override
  Stream<List<EventModel>> build() {
    _repository = ref.watch(eventRepositoryProvider);

    final authState = ref.watch(authControllerProvider);

    // Safely extract the token string without throwing null compilation errors
    final rawData = authState.valueOrNull;
    if (rawData != null && rawData is Map<String, dynamic>) {
      _token = rawData['token'] as String?;
    }

    if (_token != null) {
      _repository.processSyncQueue(_token!);
      _repository.refreshRemoteEvents(_token!);
    }

    return _repository.watchLocalEvents();
  }

  Future<void> addNewEvent(String title, String description) async {
    if (_token == null) return;

    final dummyNewEvent = EventModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      updatedAt: DateTime.now(),
    );

    await _repository.createEvent(dummyNewEvent, _token!);
  }
}
