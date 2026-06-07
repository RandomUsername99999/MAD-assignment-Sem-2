import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/navigation/routes_generator.dart';
import 'package:useful_app/presentation/themes/themes.dart';
import 'package:useful_app/providers/controllers/theme_controller.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 💡 Watch the unified state object
    final themeState = ref.watch(themeControllerProvider);

    return MaterialApp(
      title: 'Timetable X Calendar',
      scaffoldMessengerKey: scaffoldMessengerKey,
      themeMode:
          themeState.themeMode, // 💡 Read the current layout mode out of it
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      initialRoute: '/',
      onGenerateRoute: RoutesGenerator.generateRoute,
    );
  }
}
