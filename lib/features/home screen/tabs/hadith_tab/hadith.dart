import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith_screen/hadith_details.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith_screen/model/hadith_model.dart';
import 'package:islamy/l10n/app_localizations.dart';

class Hadith extends StatefulWidget {
  static const String routeName = 'hadith tab';
  Hadith({super.key});

  @override
  State<Hadith> createState() => _HadithState();
}

class _HadithState extends State<Hadith> {
  final List<HadithModel> hadithData = [];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (hadithData.isEmpty) {
      loadFile();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppImages.icHadithHeader,
          fit: BoxFit.fill,
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.4,
        ),
        Divider(
          thickness: 2,
          height: 10,
          color: Theme.of(context).dividerColor,
        ),
        Text(t.hadiths, style: Theme.of(context).textTheme.titleLarge),
        Divider(
          thickness: 2,
          color: Theme.of(context).dividerColor,
          height: 10,
        ),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () => Navigator.pushNamed(
                  context,
                  HadithDetails.routeName,
                  arguments: HadithModel(
                    title: hadithData[index].title,
                    hadithContent: hadithData[index].hadithContent,
                  ),
                ),
                child: Text(
                  //maxLines: 1,
                  hadithData[index].title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              );
            },
            separatorBuilder: (context, index) => Divider(
              color: Theme.of(context).dividerColor,
              endIndent: MediaQuery.of(context).size.width * 0.08,
              indent: MediaQuery.of(context).size.width * 0.08,
              thickness: 2,
              height: 10,
            ),
            itemCount: hadithData.length,
          ),
        ),
      ],
    );
  }

  void loadFile() {
    rootBundle.loadString("assets/files/ahadith.txt").then((fileContent) {
      // print(fileContent);
      List<String> aHadiths = fileContent.trim().split('#');
      for (int i = 0; i < aHadiths.length; i++) {
        String elhadith = aHadiths[i];
        List<String> hadithLines = elhadith.trim().split('\n');
        String title = hadithLines[0].trim();
        hadithLines.removeAt(0);
        List<String> content = hadithLines;
        hadithData.add(HadithModel(title: title, hadithContent: content));
        print(title);
        print("========================");
        print(content);
      }
      setState(() {});
    });
  }
}
