import 'package:flutter/material.dart';
import 'package:useful_app/pages/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Timetable X Calendar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textSelectionTheme: const TextSelectionThemeData(
          selectionColor: Colors.black87,
        ),
      ),
      home: LoginPage(),
    );
  }
}

//Check if logged in
//If logged in show home page
//Else show login/register page
