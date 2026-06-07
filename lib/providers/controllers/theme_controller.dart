import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:light/light.dart';
import 'package:useful_app/providers/controllers/shared_preferences_provider.dart';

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

  static const _storageKey = 'selected_theme_setting';

  @override
  ThemeState build() {
    ref.onDispose(() => _stopLightSensor());

    final prefs = ref.watch(sharedPreferencesProvider);
    final savedSettingString = prefs.getString(_storageKey);

    final savedSetting = ThemeSetting.values.firstWhere(
      (e) => e.name == savedSettingString,
      orElse: () => ThemeSetting.device,
    );

    if (savedSetting == ThemeSetting.auto) {
      scheduleMicrotask(() => _startLightSensor());
      return const ThemeState(
        themeMode: ThemeMode.system,
        themeSetting: ThemeSetting.auto,
      );
    }

    return ThemeState(
      themeMode: _mapSettingToMode(savedSetting),
      themeSetting: savedSetting,
    );
  }

  void updateThemeSetting(ThemeSetting setting) {
    final prefs = ref.read(sharedPreferencesProvider);
    prefs.setString(_storageKey, setting.name);

    if (setting == ThemeSetting.auto) {
      _startLightSensor();
    } else {
      _stopLightSensor();
      state = ThemeState(
        themeMode: _mapSettingToMode(setting),
        themeSetting: setting,
      );
    }
  }

  ThemeMode _mapSettingToMode(ThemeSetting setting) {
    switch (setting) {
      case ThemeSetting.light:
        return ThemeMode.light;
      case ThemeSetting.dark:
        return ThemeMode.dark;
      case ThemeSetting.device:
      default:
        return ThemeMode.system;
    }
  }

  // Changed to async to properly request authorization permissions
  Future<void> _startLightSensor() async {
    _stopLightSensor();

    state = ThemeState(
      themeMode: state.themeMode,
      themeSetting: ThemeSetting.auto,
    );

    _lightSensor = Light();

    try {
      // CRITICAL: Request authorization before invoking hardware sensors
      await _lightSensor?.requestAuthorization();

      _sensorSubscription = _lightSensor?.lightSensorStream.listen(
        (luxValue) {
          // Double check actual component state immutability
          if (this.state.themeSetting != ThemeSetting.auto) return;

          if (luxValue < _darkThreshold &&
              this.state.themeMode != ThemeMode.dark) {
            state = const ThemeState(
              themeMode: ThemeMode.dark,
              themeSetting: ThemeSetting.auto,
            );
          } else if (luxValue > _lightThreshold &&
              this.state.themeMode != ThemeMode.light) {
            state = const ThemeState(
              themeMode: ThemeMode.light,
              themeSetting: ThemeSetting.auto,
            );
          }
        },
        onError: (error) {
          debugPrint("Light Sensor Stream Exception: $error");
        },
      );
    } catch (e) {
      debugPrint("Could not initialize light sensor authorization: $e");
    }
  }

  void _stopLightSensor() {
    _sensorSubscription?.cancel();
    _sensorSubscription = null;
  }
}
