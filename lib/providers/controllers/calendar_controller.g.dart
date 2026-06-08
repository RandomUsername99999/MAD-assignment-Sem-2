// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$calendarEventsStreamHash() =>
    r'c995d85b57e0da61d6161a208e5495e3651128ec';

/// See also [calendarEventsStream].
@ProviderFor(calendarEventsStream)
final calendarEventsStreamProvider =
    AutoDisposeStreamProvider<List<LocalEvent>>.internal(
      calendarEventsStream,
      name: r'calendarEventsStreamProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$calendarEventsStreamHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CalendarEventsStreamRef =
    AutoDisposeStreamProviderRef<List<LocalEvent>>;
String _$calendarTasksStreamHash() =>
    r'fccc114c3dbbd8ee6fd0fdd494cc08f6402802f0';

/// See also [calendarTasksStream].
@ProviderFor(calendarTasksStream)
final calendarTasksStreamProvider =
    AutoDisposeStreamProvider<List<LocalTask>>.internal(
      calendarTasksStream,
      name: r'calendarTasksStreamProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$calendarTasksStreamHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CalendarTasksStreamRef = AutoDisposeStreamProviderRef<List<LocalTask>>;
String _$calendarControllerHash() =>
    r'36693a4f3f33610d3afd723fac888f69ee0bcbfd';

/// See also [CalendarController].
@ProviderFor(CalendarController)
final calendarControllerProvider =
    AutoDisposeAsyncNotifierProvider<CalendarController, void>.internal(
      CalendarController.new,
      name: r'calendarControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$calendarControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CalendarController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
