import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/screen/games/easy_sort.dart';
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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background_7.jpg"),
            fit: BoxFit.fill,
          ),
        ),
        child: Consumer<AlarmManager>(
          builder: (BuildContext context, AlarmManager value, Widget child) {
            value.playRingtone("0");
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    OutlineButton(
                      color: Colors.white,
                      child: Text("Cancel"),
                      splashColor: Colors.white,
                      shape: new RoundedRectangleBorder(
                          borderRadius: new BorderRadius.circular(30.0)),
                      onPressed: () {
                        _cancelAlarm(value);
                      },
                    ),
                    FlatButton(
                      color: Colors.white,
                      child: Text(
                        "Continue",
                      ),
                      onPressed: _continue,
                    ),
                    FlatButton(
                      color: Colors.white,
                      child: Text(
                        "Cancel",
                      ),
                      onPressed: () {
                        _cancelAlarm(value);
                      },
                    ),
                  ],
                ),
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
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return EasySortScreen();
    }));
  }
}
