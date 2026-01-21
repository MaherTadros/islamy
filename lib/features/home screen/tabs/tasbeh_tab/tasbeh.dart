import 'package:flutter/material.dart';
import 'package:islamy/core/helper/app_images.dart';

class Tasbeh extends StatefulWidget {
  static const String routeName = 'tasbeh tab';
  const Tasbeh({super.key});

  @override
  State<Tasbeh> createState() => _TasbehState();
}

class _TasbehState extends State<Tasbeh> {
  List<String> textChanges = ["سبحان الله", " الله أكبر", "استغفر الله"];
  int counter = 0;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.48,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: 0,
                  child: Image.asset(
                    AppImages.seb7aHeadLightTh,
                    fit: BoxFit.contain,
                  ),
                ),

                Positioned(
                  top: 35,
                  child: Image.asset(
                    AppImages.seb7aBodyLightTh,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ),
        Text(
          "عدد التسبيحات",
          style: Theme.of(context).textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),

        SizedBox(height: MediaQuery.of(context).size.height * .01),
        Container(
          width: MediaQuery.of(context).size.width * .15,
          height: MediaQuery.of(context).size.height * .08,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Color(0xffB7935F),
          ),
          child: Center(
            child: Text(
              "${counter}",
              textAlign: TextAlign.center,
              style: TextTheme.of(context).titleMedium,
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * .03),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            elevation: 8,
            backgroundColor: Color(0xffB7935F),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            fixedSize: Size(
              MediaQuery.of(context).size.width * .5,
              MediaQuery.of(context).size.height * .09,
            ),
          ),

          onPressed: () {
            currentIndex++;
            if (currentIndex >= textChanges.length) {
              currentIndex = 0;
            }
            if (counter >= 0 && counter < 30) {
              counter++;
            } else {
              counter = 0;
            }

            setState(() {});
          },
          child: Text(
            textChanges[currentIndex],
            textAlign: TextAlign.center,
            style: TextTheme.of(context).titleMedium,
          ),
        ),
      ],
    );
  }
}
