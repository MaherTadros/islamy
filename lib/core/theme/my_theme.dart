import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islamy/core/helper/app_colors.dart';
import 'package:islamy/core/helper/app_styles.dart';

class MyLightTheme {
  ThemeData lightTheme = ThemeData(
    textTheme: GoogleFonts.elMessiriTextTheme().copyWith(
      titleLarge: AppStyles.appBarTitle,
      titleMedium: AppStyles.tableTitle,
      titleSmall: AppStyles.tableContent,
      bodySmall: AppStyles.pageContent,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 20),
      backgroundColor: AppColors.secondary,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.third,
      showUnselectedLabels: false,
    ),
  );

  ThemeData darkTheme = ThemeData(
    textTheme: GoogleFonts.elMessiriTextTheme().copyWith(
      titleLarge: AppStyles.appBarTitle,
      titleMedium: AppStyles.tableTitle,
      titleSmall: AppStyles.tableContent,
      bodySmall: AppStyles.pageContent,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedIconTheme: IconThemeData(size: 25),
      unselectedIconTheme: IconThemeData(size: 20),
      backgroundColor: AppColors.secondary,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.third,
      showUnselectedLabels: false,
    ),
  );
}
