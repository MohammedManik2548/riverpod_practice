import 'package:flutter/material.dart';
import 'package:riverpod_test/core/constants/color_constants.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ColorConstants.rowWhite,

      appBarTheme: const AppBarTheme(
        backgroundColor: ColorConstants.green500,
        foregroundColor: ColorConstants.rowWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),

      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorConstants.green,
        brightness: Brightness.light,
        primary: ColorConstants.green800,
        surface: ColorConstants.lightGreen,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ColorConstants.rowBlack,

      appBarTheme: const AppBarTheme(
        backgroundColor: ColorConstants.rowBlack,
        foregroundColor: ColorConstants.rowWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),

      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorConstants.green,
        brightness: Brightness.dark,
        primary: ColorConstants.green800,
        surface: ColorConstants.refreshBlack,
      ),
    );
  }
}