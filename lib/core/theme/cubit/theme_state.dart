/// ****************** FILE INFO ******************
/// File Name: theme_state.dart
/// Purpose: Theme cubit state definitions
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

part of 'theme_cubit.dart';

@immutable
sealed class ThemeState {}

final class ThemeInitial extends ThemeState {
  final ThemeMode themeMode;
  ThemeInitial({this.themeMode = ThemeMode.system});

  /// Function Name: copyWith
  ///
  /// Purpose: Create a new ThemeInitial with an overridden themeMode.
  ///
  /// Parameters:
  /// - themeMode: optional ThemeMode to override
  ///
  /// Returns: ThemeInitial
  copyWith({ThemeMode? themeMode}) {
    return ThemeInitial(themeMode: themeMode ?? this.themeMode);
  }
}
