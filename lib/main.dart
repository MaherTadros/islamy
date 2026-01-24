import 'package:device_preview/device_preview.dart';

import 'package:islamy/features/home%20screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:islamy/features/home%20screen/manger/my_provider.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith_screen/hadith_details.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/quran.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/surah_screen/surah_details.dart';
import 'package:islamy/features/home%20screen/tabs/radio_tab/radio_tab.dart';
import 'package:islamy/features/home%20screen/tabs/tasbeh_tab/tasbeh.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:islamy/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => ChangeNotifierProvider<MyProvider>(
        create: (context) => MyProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MyProvider>(context);
    return MaterialApp(
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        AppLocalizations.delegate, //اهم حاجة
      ],

      supportedLocales: [
        Locale('ar'), // Arabic
        Locale('en'), // English
      ],
      locale: Locale(provider.languageCode),
      theme: provider.currentTheme,

      //themeMode: provider.currentMode,
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => const HomeScreen(),
        SurahDetails.routeName: (context) => const SurahDetails(),
        Hadith.routeName: (context) => Hadith(),
        Quran.routeName: (context) => Quran(),
        RadioTab.routeName: (context) => const RadioTab(),
        Tasbeh.routeName: (context) => const Tasbeh(),
        HadithDetails.routeName: (context) => HadithDetails(),
      },
    );
  }
}
