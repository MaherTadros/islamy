import 'package:flutter/material.dart';
import 'package:islamy/core/helper/app_images.dart';
import 'package:islamy/core/theme/my_theme.dart';
import 'package:islamy/features/home%20screen/manger/my_provider.dart';
import 'package:provider/provider.dart';

class RadioTab extends StatelessWidget {
  static const String routeName = 'radio tab';
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MyProvider>(context);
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
            child: provider.currentTheme == MyTheme().lightTheme
                ? Image.asset(AppImages.icRadioPlaylist, fit: BoxFit.fill)
                : Image.asset(
                    AppImages.icRadioPlaylistDarkTh,
                    fit: BoxFit.fill,
                  ),
          ),
        ],
      ),
    );
  }
}
