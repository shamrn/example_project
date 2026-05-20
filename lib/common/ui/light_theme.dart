import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final ThemeData lightTheme = ThemeData(
  visualDensity: VisualDensity.adaptivePlatformDensity,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    onSurface: AppColors.textFirst,
  ),
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundFirst,
  brightness: Brightness.light,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.transparent,
    surfaceTintColor: AppColors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: AppColors.transparent,
      systemNavigationBarColor: AppColors.transparent,
    ),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.primary,
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: AppColors.backgroundSecond,
    surfaceTintColor: AppColors.backgroundSecond,
  ),
  dialogTheme: const DialogThemeData(
    surfaceTintColor: AppColors.backgroundSecond,
    backgroundColor: AppColors.backgroundSecond,
  ),
  textSelectionTheme: AppThemes.textSelectionThemeLight,
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.primary),
  ),
);
