import 'dart:convert';
import 'dart:math';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/background_alarm_helper.dart';
import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AlarmProvider extends ChangeNotifier {
  final weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  List<AlarmEntity> _savedAlarms;

  bool forEdit = false;

  AlarmProvider.manual() {
    initAlarmsFromStorage();
    checkSavedAlarmStatus();
  }

  void checkSavedAlarmStatus() {
    var alarmIds = _savedAlarms.map((e) => e.id).toList(growable: false);
    var i = 0;
    AndroidAlarmManager.areAlarmsScheduled(alarmIds).then((value) {
      print("checking alarm status for $alarmIds = $value");
      value?.forEach((element) {
        _savedAlarms[i++].active = element;
      });
      notifyListeners();
    });
  }

  initAlarmsFromStorage() {
    _savedAlarms?.clear();
    _savedAlarms = [];
    if (AppPreferenceUtil().readString(PreferenceKeys.alarms).length > 20) {
      final jsonString = AppPreferenceUtil().readString(PreferenceKeys.alarms);

      List<dynamic> items = jsonDecode(jsonString);
      for (dynamic item in items) {
        this._savedAlarms.add(AlarmEntity.fromJson(item));
      }
    }
  }

  List<AlarmEntity> getsavedAlarms() {
    if (_savedAlarms == null) {
      initAlarmsFromStorage();
    }
    return _savedAlarms;
  }

  AlarmEntity _currentAlarm;

  set currentAlarm(AlarmEntity value) {
    _currentAlarm = value;
  }

  AlarmEntity get currentAlarm => _currentAlarm;

  List<int> getRepeatDays() {
    return _currentAlarm != null ?  _currentAlarm.repeatDays : [];
  }

  String getTime() {
    return _currentAlarm != null ? _currentAlarm.time : "";
  }

  void setTime(TimeOfDay tod) {
    if (tod != null) {
      final now = new DateTime.now();
      final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
      final format = DateFormat.jm(); //"6:00 AM"
      _currentAlarm.time = format.format(dt);
      notifyListeners();
    }
  }

  String getAlarmTitle() {
    return _currentAlarm != null ? _currentAlarm.title : "";
  }

  String setAlarmTitle(String title) {
    _currentAlarm.title = title;
    notifyListeners();
  }

  void setRepeatfor(int day) {
    if (_currentAlarm.repeatDays.contains(day)) {
      _currentAlarm.repeatDays.remove(day);
    } else {
      _currentAlarm.repeatDays.add(day);
    }
    notifyListeners();
  }

  bool isReminder() {
    return _currentAlarm == null ? false : _currentAlarm.isReminder;
  }

  void setalarmType(bool toReminder) {
    _currentAlarm.isReminder = toReminder;
    if (toReminder && _currentAlarm.gameType == null) {
      _currentAlarm.gameType = Random().nextInt(4);
    }
    notifyListeners();
  }

  void saveAlarm(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Save"),
            content: Text("Do you really want to save this?"),
            actions: <Widget>[
              FlatButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Cancel"),
              ),
              FlatButton(
                onPressed: () => _onSave(context),
                child: Text("Ok"),
              )
            ],
          );
        });
  }

  void setGameType(int value, String name) {
    _currentAlarm.gameType = value;
    _currentAlarm.gameName = name;
    notifyListeners();
  }

  void setSoundName(String value, String name) {
    _currentAlarm.soundFileUri = value;
    _currentAlarm.soundName = name;
    notifyListeners();
  }

  int getGameType() {
    return _currentAlarm.gameType;
  }

  void _onSave(BuildContext context) {
    if (_currentAlarm.id == null) {
      _currentAlarm.setId();
    }
    if (_savedAlarms == null) {
      _savedAlarms = [_currentAlarm];
    } else {
      this
          ._savedAlarms
          .removeWhere((element) => element.id == _currentAlarm.id);

      _refreshAlarmSchedule(_currentAlarm);
      scheduleAlarm(_currentAlarm);
      this._savedAlarms.add(_currentAlarm);
    }

    _currentAlarm = null;
    print(jsonEncode(_savedAlarms));
    _saveAlarmModification();

    Navigator.of(context).pop();
    Navigator.of(context).pop();
    notifyListeners();
  }

  void _saveAlarmModification() {
    AppPreferenceUtil()
        .writeString(PreferenceKeys.alarms, jsonEncode(_savedAlarms))
        .then((value) {});
  }

  void setAlarmActivation(int index, bool active) {
    this._savedAlarms[index].active = active;
    _refreshAlarmSchedule(this._savedAlarms[index]);
    _saveAlarmModification();
    notifyListeners();
  }

  void onDeleteAt(int position, BuildContext context) {
    showDialog(
        context: context,
        builder: (c) {
          return AlertDialog(
            title: Text("Delete Alarm"),
            content: Text("Do you really want to delete alarm"),
            actions: <Widget>[
              FlatButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  notifyListeners();
                },
                child: Text("Cancel"),
              ),
              FlatButton(
                onPressed: () {
                  final alarmToDelete = _savedAlarms.removeAt(position);
                  if (alarmToDelete != null) {
                    //TODO fail safe check missing : should wait for cancel future to resolve before actually deleting
                    cancelAlarm(alarmToDelete.id);
                  }
                  _saveAlarmModification();
                  Scaffold.of(context).showSnackBar(SnackBar(
                    duration: Duration(milliseconds: 200),
                    content: Text("Item deleted"),
                  ));
                  Navigator.of(context).pop();
                  notifyListeners();
                },
                child: Text("Ok"),
              )
            ],
          );
        });
  }

  AlarmEntity getAlarmById(int alarmId) {
    if (alarmId <= 0) return null;
    if (_savedAlarms == null) {
      getsavedAlarms();
    }
    return _savedAlarms.firstWhere((element) => element.id == alarmId,
        orElse: () => null);
  }

  _refreshAlarmSchedule(AlarmEntity alarm) {
    //TODO should wait for cancel and schedule alarm future callback to make sure its fail safe
    if (!alarm.active)
      return cancelAlarm(alarm.id);
    else
      return scheduleAlarm(alarm);
  }
}
