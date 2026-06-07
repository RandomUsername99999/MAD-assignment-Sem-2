import 'package:flutter/material.dart';
import 'package:useful_app/presentation/auth_gate.dart';
import 'package:useful_app/presentation/screens/auth/login_screen.dart';
import 'package:useful_app/presentation/screens/auth/register_screen.dart';
import 'package:useful_app/presentation/screens/home/home_screen.dart';

class RoutesGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const AuthGate());
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => MyHomeScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          body: Center(
            child: Text(
              "Error You Have navigated to an incorrect route!",
              style: TextStyle(color: Colors.red),
            ),
          ),
        );
      },
    );
  }
}
