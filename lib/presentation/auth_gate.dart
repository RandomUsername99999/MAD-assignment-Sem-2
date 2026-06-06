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
          return const HomeScreen(); // 🎉 Logged in!
        }
        return const LoginScreen(); // 🔒 Not logged in
      },
      loading: () => const Scaffold(
        body: Center(
          child:
              CircularProgressIndicator(), // App is booting or authenticating
        ),
      ),
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('An error occurred: $error'))),
    );
  }
}
