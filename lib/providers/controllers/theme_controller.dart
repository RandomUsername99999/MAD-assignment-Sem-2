import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:light/light.dart';

part 'theme_controller.g.dart';

enum ThemeSetting { dark, light, device, auto }

class ThemeState {
  final ThemeMode themeMode;
  final ThemeSetting themeSetting;

  const ThemeState({required this.themeMode, required this.themeSetting});
}

@riverpod
class ThemeController extends _$ThemeController {
  Light? _lightSensor;
  StreamSubscription<int>? _sensorSubscription;

  final double _darkThreshold = 15.0;
  final double _lightThreshold = 30.0;

  @override
  ThemeState build() {
    // Automatically tears down the sensor stream when the provider is disposed
    ref.onDispose(() => _stopLightSensor());

    return const ThemeState(
      themeMode: ThemeMode.system,
      themeSetting: ThemeSetting.device,
    );
  }

  void updateThemeSetting(ThemeSetting setting) {
    if (setting == ThemeSetting.auto) {
      _startLightSensor();
    } else {
      _stopLightSensor();

      ThemeMode mode;
      switch (setting) {
        case ThemeSetting.light:
          mode = ThemeMode.light;
          break;
        case ThemeSetting.dark:
          mode = ThemeMode.dark;
          break;
        case ThemeSetting.device:
        default:
          mode = ThemeMode.system;
          break;
      }

      state = ThemeState(themeMode: mode, themeSetting: setting);
    }
  }

  void _startLightSensor() {
    _stopLightSensor(); // Safely clear any pre-existing subscriptions

    // Instantly switch the setting UI to auto, keeping the current visual mode for now
    state = ThemeState(
      themeMode: state.themeMode,
      themeSetting: ThemeSetting.auto,
    );

    _lightSensor = Light();
    _sensorSubscription = _lightSensor?.lightSensorStream.listen((luxValue) {
      if (state.themeSetting != ThemeSetting.auto) return;

      if (luxValue < _darkThreshold && state.themeMode != ThemeMode.dark) {
        // Keeps the auto-chip selected but rotates the visible theme to dark
        state = const ThemeState(
          themeMode: ThemeMode.dark,
          themeSetting: ThemeSetting.auto,
        );
      } else if (luxValue > _lightThreshold &&
          state.themeMode != ThemeMode.light) {
        // Keeps the auto-chip selected but rotates the visible theme to light
        state = const ThemeState(
          themeMode: ThemeMode.light,
          themeSetting: ThemeSetting.auto,
        );
      }
    });
  }

  void _stopLightSensor() {
    _sensorSubscription?.cancel();
    _sensorSubscription = null;
  }
}
