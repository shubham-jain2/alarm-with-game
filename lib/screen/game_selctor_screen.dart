import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GameSelectorScreen extends StatelessWidget {
final List<String> _titles = ["Memory Path", "Easy Sort", "Smiles for Miles", "Known Color", "Suprise Me"];
final List<String> _subtitles = [
  "Memorize the position of the dangerous zones",
  "Sort the objects correctly to the right or left",
  "Touch only the smiling faces",
  "The color written is the color painted?",
  "Play random game everyday"
];

final List<String> _images = [
  AppIcons.memory_path,
  AppIcons.easySort,
  AppIcons.smilesForMiles,
  AppIcons.knownColor,
  AppIcons.surpriseMe,
   ];

final List<Color> _colors = [
  AppColor.appDarkPinkColor,
  AppColor.appRedColor,
  AppColor.appBlueColor,
  AppColor.appYellowColor,
  AppColor.primaryColor
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      appBar: AppBar(
        title: Text("Games", style: ThemeHelper.body1Style(context).copyWith(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: AppColor.appBackgroundColor,
        elevation: 0.0,
        iconTheme: IconThemeData(
          color: AppColor.appGreyColor
        ),
      ),
      body: ListView.builder(
          itemCount: _titles.length,
          itemBuilder: (context, position){
            return ListTile(
              title: Text(_titles[position], style: ThemeHelper.body1Style(context).copyWith(fontWeight: FontWeight.bold),),
              subtitle: Text(_subtitles[position], style: ThemeHelper.captionStyle(context).copyWith(color: AppColor.appGreyColor),) ,
              leading: Image.asset(_images[position], color: _colors[position],),

            );

          }),

    );
  }



}

