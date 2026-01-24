import 'package:flutter/material.dart';

import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/surah_screen/surah_details.dart';
import 'package:islamy/features/home%20screen/tabs/quran_tab/surah_screen/model/surahs_model.dart';
import 'package:islamy/l10n/app_localizations.dart';

class Quran extends StatelessWidget {
  static const String routeName = 'quran tab';
  Quran({super.key});
  final List<String> surahs = [
    "الفاتحة",
    "البقرة",
    "آل عمران",
    "النساء",
    "المائدة",
    "الأنعام",
    "الأعراف",
    "الأنفال",
    "التوبة",
    "يونس",
    "هود",
    "يوسف",
    "الرعد",
    "إبراهيم",
    "الحجر",
    "النحل",
    "الإسراء",
    "الكهف",
    "مريم",
    "طه",
  ];
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppImages.icQuranHeader,
          fit: BoxFit.fill,
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.4,
        ),
        Divider(
          thickness: 2,
          color: Theme.of(context).dividerColor,
          height: 10,
        ),
        Text(t.surahs, style: Theme.of(context).textTheme.titleLarge),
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
                  SurahDetails.routeName,
                  arguments: SurahsModel(suraName: surahs[index], index: index),
                ),
                child: Text(
                  surahs[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              );
            },
            separatorBuilder: (context, index) => Divider(
              endIndent: MediaQuery.of(context).size.width * 0.08,
              indent: MediaQuery.of(context).size.width * 0.08,
              thickness: 2,
              color: Theme.of(context).dividerColor,
              height: 10,
            ),
            itemCount: surahs.length,
          ),
        ),
      ],
    );
  }
}
