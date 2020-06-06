import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
      body: Consumer<SettingProvider>(
        builder: (context, model, child){
        return Consumer<AlarmProvider>(
          builder: (BuildContext context, AlarmProvider provider, Widget child) {
            return Container(
              decoration: BoxDecoration(
                gradient: getLinerGradient(model),
              ),
              child: Column(
                children: <Widget>[
                  AppBar(
                    title: Text("Game", style: AppFont.getCircular20Style()),
                    centerTitle: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0.0,
                    iconTheme: IconThemeData(
                        color: AppColor.appGreyColor
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.0),
                        color: AppColor.appBackgroundColor
                    ),
                    padding: EdgeInsets.only(top: 20.0),
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: _titles.length,
                        itemBuilder: (context, position){
                          return ListTile(
                            title: Text(_titles[position], style: AppFont.getCircular18Style(),),
                            subtitle: Text(_subtitles[position], style: AppFont.getRoboto14Style(color: AppColor.appGreyColor),) ,
                            leading: Image.asset(_images[position], color: _colors[position],),
                            onTap: () => provider.setGameType(position, _titles[position]),
                            trailing: provider.getGameType() == position && provider.currentAlarm.gameName != null

                                ? Icon(Icons.check) : Container(width: 1,),

                          );

                        }),
                  ),
                ],
              ),
            );

          },

        );
        },

      ),

    );
  }



}

