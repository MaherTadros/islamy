import 'package:islamy/core/helper/app_colors.dart';
import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/quran.dart';
import 'package:islamy/features/home%20screen/tabs/radio_tab/radio_tab.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith.dart';
import 'package:islamy/features/home%20screen/tabs/tasbeh_tab/tasbeh.dart';

import 'package:flutter/material.dart';
import 'package:islamy/l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs = [RadioTab(), Tasbeh(), Hadith(), Quran()];
  int indexBottomNav = 3;
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      height: double.infinity,
      // padding: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.bGHome),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Text(t.appName, style: Theme.of(context).textTheme.titleLarge),
          actions: [
            PopupMenuButton(
              onCanceled: () {
                print("without choose");
              },
              onSelected: (value) {
                print("you select $value");
              },
              //  icon: Icon(Icons.more_vert_sharp),
              //offset: Offset(30, 100),
              //color: AppColors.border,
              shadowColor: AppColors.secondary,
              elevation: 10,
              iconColor: AppColors.primary,
              iconSize: 30,
              tooltip: "الاعدادات",
              borderRadius: BorderRadius.circular(50),

              itemBuilder: (context) => [
                PopupMenuItem(
                  mouseCursor: SystemMouseCursors.click,
                  child: Text(
                    "language",
                    style: TextTheme.of(context).bodySmall,
                  ),
                  onTap: () {},
                  value: "language",
                ),
                PopupMenuItem(
                  child: Text(
                    "Theme mode",
                    style: TextTheme.of(context).bodySmall,
                  ),
                  onTap: () {},
                  value: "Theme mode",
                ),
              ],
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: indexBottomNav,
          onTap: (value) {
            setState(() {
              indexBottomNav = value;
            });
          },

          items: [
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppImages.icRadio)),
              label: t.radio,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppImages.icSebha)),
              label: t.tasbeeh,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppImages.icHadith)),
              label: t.hadiths,
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage(AppImages.icQuran)),
              label: t.quran,
            ),
          ],
        ),
        body: tabs[indexBottomNav],
        //       // body: tabs.elementAt(indexBottomNav),
        //       body: indexBottomNav >= 0 && indexBottomNav < tabs.length
        //           ? tabs[indexBottomNav]
        //           : Container(color: Colors.black),
        //  ),
      ),
    );
  }
}
