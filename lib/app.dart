/// ****************** FILE INFO ******************
/// File Name: app.dart
/// Purpose: Root App widget that provides app-level BlocProviders and MaterialApp
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:app/core/theme/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final GlobalKey<NavigatorState> appMainNavigatorKey =
    GlobalKey<NavigatorState>();

class App extends StatelessWidget {
  const App({super.key});

  /// Function Name: build
  ///
  /// Purpose: Provide ThemeCubit and build the MaterialApp with navigator key.
  ///
  /// Parameters:
  /// - context: BuildContext
  ///
  /// Returns: Widget
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            navigatorKey: appMainNavigatorKey,
            themeMode: context.read<ThemeCubit>().state is ThemeInitial
                ? (context.read<ThemeCubit>().state as ThemeInitial).themeMode
                : ThemeMode.system,
          );
        },
      ),
    );
  }
}
