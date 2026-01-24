import 'package:islamy/core/helper/app_colors.dart';
import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/core/theme/my_theme.dart';
import 'package:islamy/features/home%20screen/manger/my_provider.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/quran.dart';
import 'package:islamy/features/home%20screen/tabs/radio_tab/radio_tab.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith.dart';
import 'package:islamy/features/home%20screen/tabs/tasbeh_tab/tasbeh.dart';
import 'package:flutter/material.dart';
import 'package:islamy/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs = [RadioTab(), Tasbeh(), Hadith(), Quran()];
  int indexBottomNav = 3;
  String selectedLanguage = "العربية";
  String selectedOption = "";
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MyProvider>(context);
    final t = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: provider.currentTheme == MyTheme().lightTheme
              ? AssetImage(AppImages.bGHome)
              : AssetImage(AppImages.bGHomeDarkTh),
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
                if (value == t.language) {
                  showMenu(
                    context: context,
                    position: provider.languageCode == "ar"
                        ? RelativeRect.fromLTRB(
                            0,
                            kToolbarHeight,
                            MediaQuery.of(context).size.width,
                            0,
                          )
                        : RelativeRect.fromLTRB(
                            MediaQuery.of(context).size.width,
                            kToolbarHeight,
                            0,
                            0,
                          ),

                    items: [
                      PopupMenuItem(
                        value: t.arabic,
                        child: provider.languageCode == "ar"
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    t.arabic,
                                    style: TextTheme.of(context).bodySmall,
                                  ),
                                  Icon(Icons.task_alt_rounded),
                                ],
                              )
                            : Text(
                                t.arabic,
                                style: TextTheme.of(context).bodySmall,
                              ),
                        onTap: () {
                          provider.changeLanguage("ar");
                        },
                      ),
                      PopupMenuItem(
                        value: t.english,
                        child: provider.languageCode == "en"
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    t.english,
                                    style: TextTheme.of(context).bodySmall,
                                  ),
                                  Icon(Icons.task_alt_rounded),
                                ],
                              )
                            : Text(
                                t.english,
                                style: TextTheme.of(context).bodySmall,
                              ),
                        onTap: () => provider.changeLanguage("en"),
                      ),
                    ],
                  );
                  // .then((lang) {
                  //   if (lang != null) {
                  //     setState(() {
                  //       selectedLanguage = lang;
                  //     });
                  //   }
                  // });
                }
                // else {
                //   setState(() {
                //     selectedOption = value;
                //   });
                // }
                else {
                  showMenu(
                    context: context,
                    position: provider.languageCode == "ar"
                        ? RelativeRect.fromLTRB(
                            0,
                            kToolbarHeight,
                            MediaQuery.of(context).size.width,
                            0,
                          )
                        : RelativeRect.fromLTRB(
                            MediaQuery.of(context).size.width,
                            kToolbarHeight,
                            0,
                            0,
                          ),
                    items: [
                      PopupMenuItem(
                        onTap: () => provider.changeMode(MyTheme().lightTheme),
                        child: provider.currentTheme == MyTheme().lightTheme
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    t.lightMode,
                                    style: TextTheme.of(context).bodySmall,
                                  ),
                                  Icon(Icons.task_alt_rounded),
                                ],
                              )
                            : Text(
                                t.lightMode,
                                style: TextTheme.of(context).bodySmall,
                              ),
                      ),
                      PopupMenuItem(
                        onTap: () => provider.changeMode(MyTheme().darkTheme),
                        child: provider.currentTheme == MyTheme().darkTheme
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    t.darkMode,
                                    style: TextTheme.of(context).bodySmall,
                                  ),
                                  Icon(Icons.task_alt_rounded),
                                ],
                              )
                            : Text(
                                t.darkMode,
                                style: TextTheme.of(context).bodySmall,
                              ),
                      ),
                    ],
                  );
                }
              },

              //  icon: Icon(Icons.more_vert_sharp),
              //offset: Offset(30, 100),
              //color: AppColors.border,
              shadowColor: AppColors.secondary,
              elevation: 10,
              iconColor: Theme.of(context).popupMenuTheme.iconColor,
              iconSize: 30,
              tooltip: t.settings,
              borderRadius: BorderRadius.circular(50),

              itemBuilder: (context) => [
                PopupMenuItem(
                  mouseCursor: SystemMouseCursors.click,
                  child: Text(
                    t.language,
                    style: TextTheme.of(context).bodySmall,
                  ),
                  onTap: () {},
                  value: t.language,
                ),
                PopupMenuItem(
                  child: Text(t.mode, style: TextTheme.of(context).bodySmall),
                  onTap: () {},
                  value: t.mode,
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
