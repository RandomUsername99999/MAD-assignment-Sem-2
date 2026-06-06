import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:light/light.dart';

enum ThemeSetting { dark, light, device, auto }

// Use Notifier instead of StateNotifier
class ThemeController extends Notifier<ThemeMode> {
  ThemeSetting _currentSetting = ThemeSetting.device;
  Light? _lightSensor;

  final double _darkThreshold = 15.0;
  final double _lightThreshold = 30.0;

  @override
  ThemeMode build() {
    // This is your initial state (Equivalent to the constructor)
    return ThemeMode.system;
  }

  void updateThemeSetting(ThemeSetting setting) {
    _currentSetting = setting;
    if (setting == ThemeSetting.auto) {
      _startLightSensor();
    } else {
      _stopLightSensor();
      switch (setting) {
        case ThemeSetting.light:
          state = ThemeMode.light;
          break;
        case ThemeSetting.dark:
          state = ThemeMode.dark;
          break;
        case ThemeSetting.device:
          state = ThemeMode.system;
          break;
        default:
          break;
      }
    }
  }

  void _startLightSensor() {
    _lightSensor = Light();
    _lightSensor?.lightSensorStream.listen((luxValue) {
      if (_currentSetting != ThemeSetting.auto) return;

      if (luxValue < _darkThreshold && state != ThemeMode.dark) {
        state = ThemeMode.dark; // Changing state works natively here
      } else if (luxValue > _lightThreshold && state != ThemeMode.light) {
        state = ThemeMode.light;
      }
    });
  }

  void _stopLightSensor() {
    // Implement teardown if necessary
  }
}

// Declare the global provider matching modern standards
final themeControllerProvider = NotifierProvider<ThemeController, ThemeMode>(
  () {
    return ThemeController();
  },
);
