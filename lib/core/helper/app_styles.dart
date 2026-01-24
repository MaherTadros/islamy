import 'package:islamy/core/helper/app_colors.dart';
import 'package:flutter/material.dart';

class AppStyles {
  static const TextStyle appBarTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
  static const TextStyle tableTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
  static const TextStyle tableContent = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.normal,
    color: AppColors.primary,
  );
  static const TextStyle pageContent = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
    color: AppColors.primary,
  );
}

class AppDarkStyles {
  static const TextStyle appBarTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
    color: AppColors.secondaryDark,
  );
  static const TextStyle tableTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: AppColors.secondaryDark,
  );
  static const TextStyle tableContent = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryDark,
  );
  static const TextStyle pageContent = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
    color: AppColors.primaryDark,
  );
}
