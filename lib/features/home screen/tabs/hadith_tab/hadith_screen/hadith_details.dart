import 'package:flutter/material.dart';
import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/features/home%20screen/tabs/hadith_tab/hadith_screen/model/hadith_model.dart';
import 'package:islamy/features/home%20screen/tabs/widget/custom_content_card.dart';

class HadithDetails extends StatelessWidget {
  static const String routeName = 'hadith details';
  HadithDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var model = ModalRoute.of(context)!.settings.arguments as HadithModel;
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
        appBar: AppBar(title: Text(model.title), centerTitle: true),
        body: CustomContentCard(content: model.hadithContent),
      ),
    );
  }
}
