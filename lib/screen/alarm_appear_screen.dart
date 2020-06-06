import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/screen/games/known_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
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
  final months = [
    "Jan",
    "Feb",
    "Mar",
    "April",
    "May",
    "June",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];
  AlarmEntity _currentAlarm;

  @override
  void initState() {
    _currentAlarm =
        Provider.of<AlarmProvider>(context).getAlarmById(widget.currentAlarmId);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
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
                      _currentAlarm.time,
                      style: AppFont.getCircular48Style(color: Colors.white),
                    ),
                    SizedBox(height: 6,),
                    Text(
                      "${weekDays[DateTime
                          .now()
                          .weekday - 1]} · ${months[DateTime
                          .now()
                          .month]}",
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
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return KnownColorScreen();
    }));
  }
}
