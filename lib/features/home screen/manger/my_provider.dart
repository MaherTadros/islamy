import 'package:flutter/material.dart';
import 'package:islamy/core/theme/my_theme.dart';

class MyProvider extends ChangeNotifier {
  String languageCode = "en";
  ThemeData currentTheme = MyTheme().lightTheme;
  void changeLanguage(String langCode) {
    languageCode = langCode;
    notifyListeners();
  }

  void changeMode(ThemeData mode) {
    currentTheme = mode;
    notifyListeners();
  }
}
