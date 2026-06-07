// presentation/auth_gate.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/screens/auth/login_screen.dart';
import 'package:useful_app/presentation/screens/home/home_screen.dart';
import 'package:useful_app/providers/controllers/auth_controller.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen to the auth state
    final authState = ref.watch(authControllerProvider);

    return authState.when(
      data: (profile) {
        if (profile != null) {
          return const MyHomeScreen(); //Logged in!
        }
        return const LoginScreen(); //Not logged in
      },
      loading: () {
        // 💡 If the provider already holds data or null (e.g. we are sitting on the login screen),
        // keep showing the LoginScreen so the button's local spinner can do its job.
        if (authState.hasValue) {
          return const LoginScreen();
        }

        // App is booting fresh and checking tokens for the first time
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('An error occurred: $error'))),
    );
  }
}
