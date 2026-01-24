import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//import 'package:islamy/core/helper/app_colors.dart';

import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/core/theme/my_theme.dart';
import 'package:islamy/features/home%20screen/manger/my_provider.dart';

import 'package:islamy/features/home%20screen/tabs/quran_tab/surah_screen/model/surahs_model.dart';
import 'package:islamy/features/home%20screen/tabs/widget/custom_content_card.dart';
import 'package:provider/provider.dart';

class SurahDetails extends StatefulWidget {
  const SurahDetails({super.key});
  static const String routeName = 'sura details';
  @override
  State<SurahDetails> createState() => _SurahDetailsState();
}

class _SurahDetailsState extends State<SurahDetails> {
  List<String> verses = [];
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MyProvider>(context);
    var model = ModalRoute.of(context)!.settings.arguments as SurahsModel;
    if (verses.isEmpty) {
      loadFiles(model.index);
    }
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
          centerTitle: true,
          title: Text(
            model.suraName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        body: CustomContentCard(content: verses),
      ),
    );
  }

  Future<void> loadFiles(int i) async {
    String sura = await rootBundle.loadString("assets/files/${i + 1}.txt");
    List<String> suraLine = sura.split("\n");
    verses = suraLine;
    setState(() {});
  }
}
