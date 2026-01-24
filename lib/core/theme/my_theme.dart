import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islamy/core/helper/app_colors.dart';
import 'package:islamy/core/helper/app_styles.dart';

class MyTheme {
  ThemeData lightTheme = ThemeData(
    cardColor: AppColors.cardBackground,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 8,
        backgroundColor: AppColors.secondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    ),
    dividerColor: AppColors.secondary,
    popupMenuTheme: PopupMenuThemeData(iconColor: AppColors.secondary),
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
      iconTheme: IconThemeData(color: AppColors.primary),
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
      selectedLabelStyle: TextStyle(color: AppColors.primary),
    ),
  );

  ThemeData darkTheme = ThemeData(
    cardColor: AppColors.cardBackgroundDark,
    popupMenuTheme: PopupMenuThemeData(iconColor: AppColors.primaryDark),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 8,
        backgroundColor: AppColors.primaryDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    ),
    dividerColor: AppColors.primaryDark,
    textTheme: GoogleFonts.elMessiriTextTheme().copyWith(
      titleLarge: AppDarkStyles.appBarTitle,
      titleMedium: AppDarkStyles.tableTitle,
      titleSmall: AppDarkStyles.tableContent,
      bodySmall: AppDarkStyles.pageContent,
    ),
    scaffoldBackgroundColor: Colors.transparent,

    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: AppColors.primaryDark),
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedIconTheme: IconThemeData(size: 25),
      unselectedIconTheme: IconThemeData(size: 20),
      backgroundColor: AppColors.thirdDark,
      selectedItemColor: AppColors.primaryDark,
      unselectedItemColor: AppColors.secondaryDark,
      selectedLabelStyle: TextStyle(color: AppColors.primaryDark),
      showUnselectedLabels: false,
    ),
  );
}
