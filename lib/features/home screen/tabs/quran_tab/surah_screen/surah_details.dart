import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/core/helper/app_colors.dart';

import 'package:islamy/core/helper/app_images.dart';

import 'package:islamy/features/home%20screen/tabs/quran_tab/surah_screen/model/surahs_model.dart';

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
    var model = ModalRoute.of(context)!.settings.arguments as SurahsModel;
    if (verses.isEmpty) {
      loadFiles(model.index);
    }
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
          title: Text(
            model.suraName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        body: Card(
          color: AppColors.cardBackground.withOpacity(0.5),
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: Colors.transparent, width: 1),
          ),
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                child: Text(
                  verses[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              );
            },
            itemCount: verses.length,

            separatorBuilder: (context, index) => SizedBox(height: 5),
          ),
        ),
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
