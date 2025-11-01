/// ****************** FILE INFO ******************
/// File Name: theme_cubit.dart
/// Purpose: Manage theme mode state and persist it to local storage
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

const _kThemeModeKey = 'app_theme_mode';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitial());

  /// Function Name: loadThemeFromStorage
  ///
  /// Purpose: Load saved theme mode from local storage and emit it.
  ///
  /// Parameters:
  /// - none
  ///
  /// Returns: Future<void>
  Future<void> loadThemeFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getInt(_kThemeModeKey);
      if (stored != null) {
        final mode = _themeModeFromInt(stored);
        emit((state as ThemeInitial).copyWith(themeMode: mode));
      } else {
        // keep default (system)
        emit(
          (state as ThemeInitial).copyWith(
            themeMode: (state as ThemeInitial).themeMode,
          ),
        );
      }
    } catch (e) {
      // If reading fails, fall back to system (no-op)
      // In production you may want to log this.
    }
  }

  /// Function Name: setThemeMode
  ///
  /// Purpose: Persist and emit a new theme mode.
  ///
  /// Parameters:
  /// - themeMode: the ThemeMode to set and persist
  ///
  /// Returns: Future<void>
  Future<void> setThemeMode(ThemeMode themeMode) async {
    // Persist first, then emit so the source of truth is storage.
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_kThemeModeKey, themeMode.index);
    } catch (e) {}

    emit((state as ThemeInitial).copyWith(themeMode: themeMode));
  }

  /// Function Name: toggleThemeMode
  ///
  /// Purpose: Cycle between light -> dark -> system -> light and persist selection.
  ///
  /// Parameters:
  /// - none
  ///
  /// Returns: Future<void>
  Future<void> toggleThemeMode() async {
    if (state is ThemeInitial) {
      final currentMode = (state as ThemeInitial).themeMode;
      if (currentMode == ThemeMode.light) {
        await setThemeMode(ThemeMode.dark);
      } else if (currentMode == ThemeMode.dark) {
        await setThemeMode(ThemeMode.system);
      } else {
        await setThemeMode(ThemeMode.light);
      }
    }
  }

  ThemeMode _themeModeFromInt(int value) {
    return ThemeMode.values[value];
  }
}
