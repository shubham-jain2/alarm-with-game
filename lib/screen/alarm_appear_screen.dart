import 'dart:math';

import 'package:behend/game_helper.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class AlarmAppearScreen extends StatefulWidget {
  final int currentAlarmId;


  AlarmAppearScreen(this.currentAlarmId);

  @override
  _AlarmAppearScreenState createState() => _AlarmAppearScreenState();
}

class _AlarmAppearScreenState extends State<AlarmAppearScreen> {
  final weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
  final months = ["Jan", "Feb", "Mar", "April","May", "June", "Jul", "Aug", "Sep", "Oct", "Nov","Dec"];
  final backbrounds = [
    "",
    AppImages.background1,
    AppImages.background2,
    AppImages.background3,
    AppImages.background4,
    AppImages.background5,
    AppImages.background6,
    AppImages.background7,
    AppImages.background8,
    AppImages.background9,
    AppImages.background10,
    AppImages.background11,
    AppImages.background12,
  ];

  @override
  Widget build(BuildContext context) {
    AppPreferenceUtil().writeString(PreferenceKeys.alarmBackground,  backbrounds[Random().nextInt(12)]);
    return Material(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppPreferenceUtil().readString(PreferenceKeys.alarmBackground)),
            fit: BoxFit.fill,
          ),
        ),
        child: Consumer<AlarmManager>(
          builder: (BuildContext context, AlarmManager value, Widget child) {
            value.playRingtone("0");
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SafeArea(
                    child: Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Image.asset(AppImages.logo),
                )),
                Column(
                  children: <Widget>[
                    Image.asset(AppIcons.allarmIconBig),
                    SizedBox(height: 6,),
                    Text(
                      "07:00 AM",
                      style: AppFont.getCircular48Style(color: Colors.white),
                    ),
                    SizedBox(height: 6,),
                    Text(
                      "${weekDays[DateTime.now().weekday - 1]} · ${months[DateTime.now().month]}",
                      style: AppFont.getCircular18Style(color: Colors.white),
                    )
                  ],
                ),
                Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SizedBox(
                          height: 50,
                          width: 150,
                          child: OutlineButton(
                            borderSide: BorderSide(color: Colors.white),
                            color: Colors.white,
                            child: Text(
                              "Cancel",
                              style: AppFont.getCircular16Style(
                                  color: Colors.white),
                            ),
                            splashColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: new BorderRadius.circular(14.0)),
                            onPressed: () {
                              _cancelAlarm(value);
                            },
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          height: 50,
                          width: 150,
                          child: FlatButton(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14.0)),
                            color: Colors.white,
                            child: Text(
                              "Continue",
                              style: AppFont.getCircular16Style(),
                            ),
                            onPressed: _continue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 60,
                      width: double.maxFinite,
                      color: Colors.white.withOpacity(0.75),
                      child: Center(child: Text("AD SPACE")),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }

  void _cancelAlarm(AlarmManager value) {
    value.stopRingtone();
  }

  void _continue() {
    updateScoreCard();
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return EasySortScreen();
    }));
  }
}
