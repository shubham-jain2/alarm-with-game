import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/game_selctor_screen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/screen/sound_selector_screen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AlarmViewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Consumer<SettingProvider>(
        builder: (context, model, child) {
          return Container(
            decoration: BoxDecoration(gradient: getLinerGradient(model)),
            child: Column(
              children: <Widget>[
                AppBar(
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0.0,
                  iconTheme: IconThemeData(color: AppColor.appGreyColor),
                  actions: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0, right: 10.0, bottom: 10.0),
                      child: SizedBox(
                        width: 80,
                        child: RaisedButton(
                          elevation: 0.0,
                          onPressed: () {},
                          color: AppColor.primaryColor,
                          child: Text(
                            "Save",
                            style: TextStyle(color: Colors.white),
                          ),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0)),
                        ),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20, right: 20.0),
                  child: ListView(
                    shrinkWrap: true,
                    children: <Widget>[
                      _getAlarmWidget(context),
                      _getTitle(context),
                      _getAlarmType(context),
                      _getRepeatType(context),
                      _soundSelection(context),
                      _gameSelection(context),
                      SizedBox(
                        height: 50,
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _getAlarmWidget(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (BuildContext context, Widget child) {
              return SingleChildScrollView(
                child: Theme(
                  child: child,
                  data: ThemeData(
                    buttonTheme:
                        ButtonThemeData(textTheme: ButtonTextTheme.accent),
                    primaryColor: Colors.white,
                    accentColor: AppColor.primaryColor,
                    splashColor: AppColor.primaryColor,
                    buttonColor: AppColor.primaryColor,
                  ),
                ),
              );
            });
      },
      child: Container(
        margin: EdgeInsets.only(top: 10.0),
        alignment: Alignment.center,
        height: 150,
        child: Text(
          "07:00 AM",
          style: AppFont.getCircular48Style(),
        ),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
      ),
    );
  }

  Widget _getTitle(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16.0),
      padding: EdgeInsets.only(left: 10.0, right: 10.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10.0))),
      height: 50,
      child: TextField(
          decoration: InputDecoration(
        hintText: " Title",
        hintStyle: AppFont.getRoboto14Style(color: AppColor.appGreyColor),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
        labelStyle: new TextStyle(color: const Color(0xFF424242)),
      )),
    );
  }

  Widget _getAlarmType(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16),
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Reminder",
                  style: AppFont.getCircular16Style(color: Colors.white),
                ),
                decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.all(Radius.circular(14.0))),
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Wake Up",
                  style:
                      AppFont.getCircular16Style(color: AppColor.appBlackColor),
                ),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(14.0))),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _getRepeatType(BuildContext context) {
    List<Widget> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(Container(
        alignment: Alignment.center,
        width: 40,
        height: 50,
        child: Text(
          "M",
          style: AppFont.getRoboto14Style(color: Colors.white, isBold: true),
        ),
        decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.all(Radius.circular(14.0))),
      ));
    }

    return Container(
      height: 100,
      margin: EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "Repeat",
            style: AppFont.getCircular18Style(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days,
          )
        ],
      ),
    );
  }

  Widget _soundSelection(BuildContext context) {
    return Container(
      height: 100,
      margin: EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "Sound",
            style: AppFont.getCircular18Style(),
          ),
          Container(
            child: ListTile(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SoundSelectorScreen()));
              },
              title: Text(
                "Select",
                style: AppFont.getRoboto14Style(color: AppColor.appGreyColor),
              ),
              trailing: Icon(Icons.keyboard_arrow_down),
            ),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.0), color: Colors.white),
          )
        ],
      ),
    );
  }

  Widget _gameSelection(BuildContext context) {
    return Container(
      height: 100,
      margin: EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "Game",
            style: AppFont.getCircular18Style(),
          ),
          Container(
            child: ListTile(
              title: Text(
                "Select",
                style: AppFont.getRoboto14Style(color: AppColor.appGreyColor),
              ),
              trailing: Icon(Icons.keyboard_arrow_down),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GameSelectorScreen()),
                );
              },
            ),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.0), color: Colors.white),
          )
        ],
      ),
    );
  }
}
