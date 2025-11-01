import 'package:app/app.dart';
import 'package:app/core/theme/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomColorModel {
  Color lightColor;
  Color darkColor;

  CustomColorModel({required this.lightColor, required this.darkColor});

  Color get color {
    return (appMainNavigatorKey.currentContext!.read<ThemeCubit>().state
                    as ThemeInitial)
                .themeMode ==
            ThemeMode.light
        ? lightColor
        : darkColor;
  }
}
