import 'package:app/core/theme/custom_color_model.dart';
import 'package:flutter/material.dart';

class AppColors {
  static Color get primaryColor =>
      CustomColorModel(lightColor: Colors.blue, darkColor: Colors.blue).color;
  static Color get primaryTextColor =>
      CustomColorModel(lightColor: Colors.black, darkColor: Colors.white).color;
  static Color get secondaryTextColor => CustomColorModel(
    lightColor: Colors.grey,
    darkColor: Colors.grey.shade300,
  ).color;
  static Color get scaffoldBackgroundColor =>
      CustomColorModel(lightColor: Colors.white, darkColor: Colors.black).color;
}
