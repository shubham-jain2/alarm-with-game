import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/game_selector_screen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/screen/sound_selector_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AlarmModifyScreen extends StatelessWidget {

  final _alramTitleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Consumer<SettingProvider>(
        builder: (context, model, child) {
          return Container(
            decoration: BoxDecoration(gradient: getLinerGradient(model)),
            child: Consumer<AlarmProvider>(
              builder: (context, provider, child) {

                return Column(
                  children: <Widget>[
                    AppBar(
                      centerTitle: true,
                      backgroundColor: Colors.transparent,
                      elevation: 0.0,
                      leading:  IconButton(
                          icon:  Icon(Icons.arrow_back),
                          onPressed: (){
                            provider.currentAlarm = AlarmEntity();
                            Navigator.of(context).pop();
                          }),
                      iconTheme: IconThemeData(color: AppColor.appGreyColor),
                      actions: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 10.0, right: 10.0, bottom: 10.0),
                          child: SizedBox(
                            width: 80,
                            child: RaisedButton(
                              elevation: 0.0,
                              onPressed: () => save(provider, context),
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
                    Expanded(
                      child: Padding(
                          padding: EdgeInsets.only(left: 20, right: 20.0),
                          child: ListView(
                            shrinkWrap: true,
                            children: <Widget>[
                              _getAlarmWidget(context, provider),
                              SizedBox(
                                height: 16.0,
                              ),
                              _getTitle(context, provider),
                              SizedBox(
                                height: 16.0,
                              ),
                              _getAlarmType(context, provider),
                              SizedBox(
                                height: 20.0,
                              ),
                              _getRepeatType(context, provider),
                              SizedBox(
                                height: 20.0,
                              ),
                              _soundSelection(context, provider),
                              SizedBox(
                                height: 20.0,
                              ),
                              if (!provider.isReminder())
                                _gameSelection(context, provider),
                              SizedBox(
                                height: 50,
                              )
                            ],
                          ),
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _getAlarmWidget(BuildContext context, AlarmProvider provider) {
    return GestureDetector(
      onTap: () async {
        showTimePicker(

          context: context,
          initialTime: TimeOfDay.now(),
          builder: (BuildContext context, Widget child) {
            return Theme(
              data: ThemeData(
                buttonTheme:
                ButtonThemeData(textTheme: ButtonTextTheme.accent),
                primaryColor: Colors.white,
                accentColor: AppColor.primaryColor,
                splashColor: AppColor.primaryColor,
                buttonColor: AppColor.primaryColor,

              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                    alwaysUse24HourFormat: false),
                child: child,
              ),
            );
          },
        ).then((value) {
          provider.setTime(value);
        });
      },
      child: Container(
        margin: EdgeInsets.only(top: 10.0),
        alignment: Alignment.center,
        height: 160,
        child: Text(
          provider.getTime(),
          style: AppFont.getCircular48Style(),
        ),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
      ),
    );
  }


  Widget _getTitle(BuildContext context, AlarmProvider provider) {
    _alramTitleController.text = provider.currentAlarm != null ? provider.currentAlarm.title : "";
    return Container(
      padding: EdgeInsets.only(left: 10.0, right: 10.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10.0))),
      height: 50,
      child: TextField(
       onEditingComplete: (){
         FocusScope.of(context).unfocus();
       },
          controller: _alramTitleController,
          decoration: InputDecoration(
            hintText: " Title",
            hintStyle: AppFont.getRoboto14Style(color: AppColor.appGreyColor),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
            ),
            labelStyle: TextStyle(color: const Color(0xFF424242)),
          )),

    );
  }

  Widget _getAlarmType(BuildContext context, AlarmProvider provider) {
    return Container(
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: GestureDetector(
              onTap: () => provider.setalarmType(true),
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Reminder",
                  style: AppFont.getCircular16Style(color:
                  !provider.isReminder()
                      ? AppColor.appBlackColor
                      : Colors.white),
                ),
                decoration: BoxDecoration(
                    color: provider.isReminder()
                        ? AppColor.primaryColor
                        : Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(14.0))),
              ),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => provider.setalarmType(false),
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Wake Up",
                  style: AppFont.getCircular16Style(
                      color: provider.isReminder()
                          ? AppColor.appBlackColor
                          : Colors.white),
                ),
                decoration: BoxDecoration(
                    color: provider.isReminder()
                        ? Colors.white
                        : AppColor.primaryColor,
                    borderRadius: BorderRadius.all(Radius.circular(14.0))),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _getRepeatType(BuildContext context, AlarmProvider provider) {
    List<Widget> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(GestureDetector(
        onTap: () => provider.setRepeatfor(i),
        child: Container(
          alignment: Alignment.center,
          width: 40,
          height: 50,
          child: Text(
           "${provider.weekDays[i][0]}",
            style: AppFont.getRoboto14Style(
                color: !provider.getRepeatDays().contains(i)
                    ? AppColor.appGreyColor
                    : Colors.white,
                isBold: true),
          ),
          decoration: BoxDecoration(
              color: provider.getRepeatDays().contains(i)
                  ? AppColor.primaryColor
                  : Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(14.0))),
        ),
      ));
    }

    return Container(
      height: 90,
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

  Widget _soundSelection(BuildContext context, AlarmProvider provider) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(bottom: 16.0),
            child: Text(
              "Sound",
              style: AppFont.getCircular18Style(),
            ),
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
             provider.currentAlarm == null || provider.currentAlarm.soundName == null
                ? "Select"
                : provider.currentAlarm.soundName,
                style: AppFont.getRoboto14Style(
                    color: provider.currentAlarm == null || provider.currentAlarm.soundName == null
                    ? AppColor.appGreyColor
                : AppColor.appBlackColor),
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

  Widget _gameSelection(BuildContext context, AlarmProvider provider) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              "Games",
              style: AppFont.getCircular18Style(),
            ),
          ),
          Container(
            child: ListTile(
              title: Text(
               provider.currentAlarm == null || provider.currentAlarm.gameName == null
                    ? "Select"
                    : provider.currentAlarm.gameName,
                style: provider.currentAlarm == null ||provider.currentAlarm.gameName == null
                    ? AppFont.getRoboto14Style(color: AppColor.appGreyColor)
                : AppFont.getRoboto14Style(color: AppColor.appBlackColor),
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

  void save(AlarmProvider provider, BuildContext context) {
    if (_alramTitleController.text == ""){
      showErrorDialogue("Title shouldn't be empty", context);
      return;
    }
if (provider.getRepeatDays().isEmpty) {
  showErrorDialogue("Select atleast  one day", context);
  return;
}

if (provider.currentAlarm.soundFileUri == null) {
  showErrorDialogue("Please Select a sound", context);
  return;
}

if (!provider.currentAlarm.isReminder && provider.currentAlarm.gameName == null )  {
  showErrorDialogue("Please Select a game", context);
  return;
}

provider.setAlarmTitle(_alramTitleController.text);
provider.saveAlarm(context);


  }

  void showErrorDialogue(String content, BuildContext context) {
    showDialog(context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Error", style: AppFont.getCircular18Style(),),
            content: Text(content,
              style: AppFont.getRoboto14Style(color: AppColor.appGreyColor, isBold: false),),
            actions: <Widget>[
              FlatButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Ok"),
              )
            ],

          );
        }
    );
  }


}
