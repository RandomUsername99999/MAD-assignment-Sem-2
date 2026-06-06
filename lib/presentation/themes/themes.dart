import 'package:flutter/material.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';

class AppThemes {
  //Light Theme
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: Color.fromARGB(255, 207, 207, 207),
      secondary: Colors.black,
    ),
    textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.deepPurple)),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: Colors.white38,
    ),
    extensions: const [
      AppGradientTheme(
        bgGradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 96, 105, 115),
            Colors.white,
            Color.fromARGB(255, 96, 105, 115),
          ],
        ),
        cardGradient: LinearGradient(
          colors: [Colors.cyan, Colors.cyanAccent, Colors.cyan],
        ),
        cardOutlineColor: Colors.black,
      ),
    ],
  );

  //Dark Theme
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Colors.black,
      secondary: Colors.white,
    ),
    textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.white)),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: Colors.black,
    ),
    extensions: const [
      AppGradientTheme(
        bgGradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 96, 105, 115),
            Colors.black,
            Color.fromARGB(255, 96, 105, 115),
          ],
        ),
        cardGradient: LinearGradient(
          colors: [Color.fromARGB(255, 8, 74, 150), Colors.blue],
        ),
        cardOutlineColor: Colors.black,
      ),
    ],
  );
}
