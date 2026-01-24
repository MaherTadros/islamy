import 'package:flutter/material.dart';

class CustomContentCard extends StatelessWidget {
  const CustomContentCard({super.key, required this.content});
  final List<String> content;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Card(
          color: Theme.of(context).cardColor,
          margin: EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: Colors.transparent, width: 1),
          ),
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                child: Text(
                  //maxLines: 5,
                  content[index].trim(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              );
            },
            itemCount: content.length,
            separatorBuilder: (context, index) => SizedBox(height: 5),
          ),
        ),
      ),
    );
  }
}
