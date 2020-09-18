import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/game_selector_screen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/screen/sound_selector_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AlarmModifyScreen extends StatefulWidget {
  final AlarmEntity currentAlarm;

  const AlarmModifyScreen({Key key, this.currentAlarm}) : super(key: key);

  @override
  _AlarmModifyScreenState createState() =>
      _AlarmModifyScreenState(currentAlarm ?? AlarmEntity());
}

class _AlarmModifyScreenState extends State<AlarmModifyScreen> {
  final _alarmTitleController = TextEditingController();
  final AlarmEntity _currentAlarm;

  _AlarmModifyScreenState(this._currentAlarm);

  @override
  void initState() {
    super.initState();
    _alarmTitleController.text = _currentAlarm.title;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        // decoration: BoxDecoration(gradient: getLinerGradient()),
        child: Consumer<AlarmProvider>(
          builder: (context, provider, child) {
            return Column(
              children: <Widget>[
                getAppBarWidget(
                    context,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        IconButton(
                            icon: Icon(
                              Icons.arrow_back,
                              color: AppColor.appGreyColor,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            }),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: SizedBox(
                            width: 100,
                            child: RaisedButton(
                              elevation: 0.0,
                              onPressed: () => save(provider, context),
                              color: AppColor.primaryColor,
                              child: Text(
                                "Guardar",
                                style: TextStyle(color: Colors.white),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0)),
                            ),
                          ),
                        )
                      ],
                    ),
                    height: 56.0),
                Expanded(
                  child: getFadingEdgeParent(
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: ListView(
                          padding: EdgeInsets.symmetric(vertical: 0.0),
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
                            if (!_currentAlarm.isReminder)
                              _gameSelection(context, provider),
                            SizedBox(
                              height: 100,
                            )
                          ],
                        ),
                      ),
                      context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _getAlarmWidget(BuildContext context, AlarmProvider provider) {
    return GestureDetector(
      onTap: () async {
        showTimePicker(
          context: context,
          initialTime: TimeOfDay(
              hour: TimeOfDay.now().hour, minute: TimeOfDay.now().minute + 1),
          // builder: (BuildContext context, Widget child) {
          //   return Theme(
          //     data: ThemeData(
          //       buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.accent),
          //       primaryColor: Colors.white,
          //       accentColor: AppColor.primaryColor,
          //       splashColor: AppColor.primaryColor,
          //       buttonColor: AppColor.primaryColor,
          //     ),
          //     child: MediaQuery(
          //       data: MediaQuery.of(context)
          //           .copyWith(alwaysUse24HourFormat: false),
          //       child: child,
          //     ),
          //   );
          // },
          builder: (BuildContext context, Widget child) {
            return Theme(
              data: ThemeData.light().copyWith(
                // primaryColor: AppColor.primaryColor,
                primaryColor: AppColor.appGreyColor,
                colorScheme: ColorScheme.light(
                  primary: AppColor.appGreyColor,
                ),
                buttonTheme:
                    ButtonThemeData(textTheme: ButtonTextTheme.primary),
              ),
              child: child,
            );
          },
        ).then((value) {
          setState(() {
            _currentAlarm.setTime(value);
          });
        });
      },
      child: Container(
        margin: EdgeInsets.only(top: 10.0),
        alignment: Alignment.center,
        height: 160,
        child: Text(
          _currentAlarm.time,
          style: AppFont.getCircular48Style(),
        ),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
      ),
    );
  }

  Widget _getTitle(BuildContext context, AlarmProvider provider) {
    return Container(
      padding: EdgeInsets.only(left: 10.0, right: 10.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10.0))),
      height: 50,
      child: TextField(
          onEditingComplete: () {
            _currentAlarm.title = _alarmTitleController.text;
            FocusScope.of(context).unfocus();
          },
          controller: _alarmTitleController,
          decoration: InputDecoration(
            hintText: " Titulo",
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
              onTap: () {
                setState(() {
                  _currentAlarm.setAlarmType(true);
                });
              },
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Recordatorio",
                  style: AppFont.getCircular16Style(
                      color: !_currentAlarm.isReminder
                          ? AppColor.appBlackColor
                          : Colors.white),
                ),
                decoration: BoxDecoration(
                    color: _currentAlarm.isReminder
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
              onTap: () {
                setState(() {
                  _currentAlarm.setAlarmType(false);
                });
              },
              child: Container(
                alignment: Alignment.center,
                height: 50,
                child: Text(
                  "Despertador",
                  style: AppFont.getCircular16Style(
                      color: _currentAlarm.isReminder
                          ? AppColor.appBlackColor
                          : Colors.white),
                ),
                decoration: BoxDecoration(
                    color: _currentAlarm.isReminder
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
        onTap: () {
          setState(() {
            _currentAlarm.setRepeatfor(i);
          });
        },
        child: Container(
          alignment: Alignment.center,
          width: 40,
          height: 50,
          child: Text(
            "${weekDays[i][0]}",
            style: AppFont.getRoboto14Style(
                color: !_currentAlarm.repeatDays.contains(i)
                    ? AppColor.appGreyColor
                    : Colors.white,
                isBold: true),
          ),
          decoration: BoxDecoration(
              color: _currentAlarm.repeatDays.contains(i)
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
            "Repetir",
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
              "Sonido",
              style: AppFont.getCircular18Style(),
            ),
          ),
          Container(
            child: ListTile(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SoundSelectorScreen(
                              selectedSoundName: _currentAlarm.soundName ?? "",
                            ))).then((value) {
                  if (value != null) {
                    setState(() {
                      _currentAlarm.setSound(value);
                    });
                  }
                });
              },
              title: Text(
                _currentAlarm.soundName == null
                    ? "Elegir"
                    : _currentAlarm.soundName,
                style: AppFont.getRoboto14Style(
                    color: _currentAlarm.soundName == null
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
              "Juego",
              style: AppFont.getCircular18Style(),
            ),
          ),
          Container(
            child: ListTile(
              title: Text(
                _currentAlarm.gameName == null
                    ? "Elegir"
                    : _currentAlarm.gameName,
                style: _currentAlarm.gameName == null
                    ? AppFont.getRoboto14Style(color: AppColor.appGreyColor)
                    : AppFont.getRoboto14Style(color: AppColor.appBlackColor),
              ),
              trailing: Icon(Icons.keyboard_arrow_down),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => GameSelectorScreen(
                            selectedGameName: _currentAlarm.gameName,
                            selectedGameType: _currentAlarm.gameType,
                          )),
                ).then((value) {
                  if (value != null)
                    setState(() {
                      _currentAlarm.setGame(value);
                    });
                });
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
    if (_alarmTitleController.text == "") {
      showErrorDialogue("El titulo no debe estar vacío", context);
      return;
    }
    if (_currentAlarm.repeatDays.isEmpty) {
      showErrorDialogue("Selecciona al menos un día", context);
      return;
    }

    if ((_currentAlarm.soundName ?? '').isEmpty) {
      showErrorDialogue("Selecciona un Juego", context);
      return;
    }

    if (!_currentAlarm.isReminder && _currentAlarm.gameName == null) {
      showErrorDialogue("Selecciona un Sonido", context);
      return;
    }

    setState(() {
      _currentAlarm.title = _alarmTitleController.text;
    });
    provider.saveAlarm(context, _currentAlarm);
  }

  void showErrorDialogue(String content, BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Error",
              style: AppFont.getCircular18Style(),
            ),
            content: Text(
              content,
              style: AppFont.getRoboto14Style(
                  color: AppColor.appGreyColor, isBold: false),
            ),
            actions: <Widget>[
              FlatButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Aceptar"),
              )
            ],
          );
        });
  }
}
