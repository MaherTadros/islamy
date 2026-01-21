import 'package:flutter/material.dart';
import 'package:islamy/core/helper/app_images.dart';

class RadioTab extends StatelessWidget {
  static const String routeName = 'radio tab';
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100),
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppImages.radioImage,
            fit: BoxFit.fill,
            width: double.infinity,
            height: MediaQuery.of(context).size.height * .25,
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .03),
          Text(
            "إذاعة القرآن الكريم",
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: MediaQuery.of(context).size.height * .05),
          SizedBox(
            height: MediaQuery.of(context).size.height * .05,
            width: MediaQuery.of(context).size.width * .5,
            child: Image.asset(AppImages.icRadioPlaylist, fit: BoxFit.fill),
          ),
          // Expanded(child: SizedBox()),
        ],
      ),
    );
  }
}
