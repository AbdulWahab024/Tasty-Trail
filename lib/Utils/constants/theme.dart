
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class AppTheme{
  // ------------------ Light Theme-----------------//
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    primaryColor: AppColors.primaryColorLT,
    scaffoldBackgroundColor: AppColors.backgroundColorLT,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundColorLT,
      foregroundColor: AppColors.textPrimaryColorLT,
    )
  );
  // ------------------ Dark Theme-----------------//
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryColorDT,
    scaffoldBackgroundColor: AppColors.backgroundColorDT,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundColorDT,
      foregroundColor: AppColors.textPrimaryColorDT,
    )
  );
}