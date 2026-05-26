import 'package:flutter/material.dart';
import 'package:useful_app/pages/login.dart';
import 'package:useful_app/themes/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Timetable X Calendar',
      theme: AppThemes.lightTheme,
      home: LoginPage(),
      routes: {
        '/': (context) =>
            LoginPage(), //The default is usually loading page not sure for now
      },
    );
  }
}

//Check if logged in
//If logged in show home page
//Else show login/register page
