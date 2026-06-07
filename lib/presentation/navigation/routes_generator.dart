import 'package:flutter/material.dart';
import 'package:useful_app/presentation/auth_gate.dart';
import 'package:useful_app/presentation/screens/organization/organization_screen.dart';
import 'package:useful_app/presentation/screens/profile/profile_screen.dart';
import 'package:useful_app/presentation/screens/auth/login_screen.dart';
import 'package:useful_app/presentation/screens/auth/register_screen.dart';
import 'package:useful_app/presentation/screens/calendar/calendar_screen.dart';
import 'package:useful_app/presentation/screens/friends/friend_screen.dart';
import 'package:useful_app/presentation/screens/setttings/settings_screen.dart';
import 'package:useful_app/presentation/screens/timetable/timetable_screen.dart';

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
        return MaterialPageRoute(builder: (_) => CalendarScreen());
      case '/settings':
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case '/timetable':
        return MaterialPageRoute(builder: (_) => TimetableScreen());
      case '/friend':
        return MaterialPageRoute(builder: (_) => FriendScreen());
      case '/organization':
        return MaterialPageRoute(builder: (_) => OrganizationScreen());
      case '/profile':
        return MaterialPageRoute(builder: (_) => ProfileScreen());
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
