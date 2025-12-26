import 'package:flutter/material.dart';
import 'app_color.dart';

class AppTheme {
  AppTheme._();

  static final lightColorScheme = ColorScheme.fromSeed(
    seedColor: AppColor().blue,
    brightness: Brightness.light,
    error: AppColor().red,
    surface: AppColor().white,
  );

  static final darkColorScheme = ColorScheme.fromSeed(
    seedColor: AppColor().blue,
    brightness: Brightness.dark,
    error: AppColor().red300,
    surface: AppColor().black,
  );

  // ---------------- LIGHT THEME ----------------
  static final lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    colorScheme: lightColorScheme,
    scaffoldBackgroundColor: AppColor().white,
    cardColor: AppColor().white,
    dialogBackgroundColor: AppColor().white,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColor().backgroundLight,
      surfaceTintColor: AppColor().backgroundLight,
      modalBackgroundColor: AppColor().backgroundLight,
    ),

    // NOTE: use TabBarThemeData (expected type) not TabBarTheme
    tabBarTheme: TabBarThemeData(
      labelColor: AppColor().blue,
      unselectedLabelColor: AppColor().grey800,
      // TabBarThemeData uses indicator for older versions — we don't set it here for M3
      // If any property name causes analyzer error, it's safe to remove that line.
      dividerColor: Colors.transparent,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
    ),

    textTheme: TextTheme().apply(
      displayColor: AppColor().black,
      bodyColor: AppColor().grey800,
    ),
  );

  // ---------------- DARK THEME ----------------
  static final darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    colorScheme: darkColorScheme,
    scaffoldBackgroundColor: AppColor().black,
    cardColor: AppColor().grey900,
    dialogBackgroundColor: AppColor().black,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColor().backgroundDark,
      surfaceTintColor: AppColor().backgroundDark,
      modalBackgroundColor: AppColor().backgroundDark,
    ),

    tabBarTheme: TabBarThemeData(
      labelColor: AppColor().white,
      unselectedLabelColor: AppColor().grey700,
      dividerColor: Colors.transparent,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
    ),

    textTheme: TextTheme().apply(
      displayColor: AppColor().white,
      bodyColor: AppColor().white,
    ),
  );
}
