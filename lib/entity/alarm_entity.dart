import 'dart:convert';
import 'dart:math';

import 'package:behend/utils/RandomString.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

const List<String> allGameImages = [
  AppIcons.memory_path,
  AppIcons.easySort,
  AppIcons.smilesForMiles,
  AppIcons.knownColor,
  AppIcons.surpriseMe,
  AppIcons.reminder
];
const List<Color> allGameColors = [
  AppColor.appPinkColor,
  AppColor.appRedColor,
  AppColor.appBlueColor,
  AppColor.appAmberColor,
  AppColor.primaryColor,
  AppColor.appBlueColor
];

class AlarmEntity {
  int id;
  String title;
  String time = "07:00 AM";
  bool isReminder = false;
  List<int> repeatDays = []; //0 monday .... 6 sunday
  bool active = true;
  int gameType; //  0 memory path, 1 easy sort, 2 smiles fo miles, 3 known color, 4 Surprise me
  String gameName;

  String soundFileUri;
  String soundName;

  // it starts from zero to alarms list size -1
  int sortOrder;

  Color get gameColor =>
      (isReminder) ? AppColor.appBlueColor : allGameColors[gameType];

  Color get shadeColor => (isReminder)
      ? AppColor.appBlueColor.withOpacity(0.15)
      : allGameColors[gameType].withOpacity(0.15);

  String get gameIcon =>
      isReminder ? AppIcons.reminder : allGameImages[gameType];

  AlarmEntity();
  AlarmEntity.dummy() {
    this.id = DateTime.now().millisecondsSinceEpoch;
    this.title = randomAlpha(10);
    repeatDays = [0];
    gameType = 1;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['time'] = this.time;
    data['isReminder'] = this.isReminder;
    data['days'] = jsonEncode(this.repeatDays);
    data['isActive'] = this.active;
    data['gameType'] = this.gameType;
    data['gameName'] = this.gameName;
    data['soundName'] = this.soundName;
    data['soundType'] = this.soundFileUri;
    data['sortOrder'] = this.sortOrder;
    return data;
  }

  AlarmEntity.fromJson(Map<String, dynamic> parsedJson) {
    this.id = parsedJson['id'];
    this.title = parsedJson['title'];
    this.time = parsedJson['time'];
    this.isReminder = parsedJson['isReminder'];

    this.repeatDays = ((json.decode(parsedJson['days'])) as List<dynamic>)
        .map((e) => e as int)
        .toList();
    repeatDays.sort();
    this.active = parsedJson['isActive'];
    this.gameType = parsedJson['gameType'];
    this.sortOrder = parsedJson['sortOrder'];
    this.gameName = parsedJson['gameName'];
    this.soundName = parsedJson['soundName'];
    this.soundFileUri = parsedJson['soundType'].toString();
  }

  int getUniqueId() {
    final id = (AppPreferenceUtil().readInt(PreferenceKeys.unigueId) ?? 4) + 1;
    AppPreferenceUtil().writeInt(PreferenceKeys.unigueId, id);
    return id;
  }

  void setAlarmType(bool toReminder) {
    isReminder = toReminder;
    if (toReminder) {
      gameType = Random().nextInt(4);
    }
  }

  void setRepeatfor(int day) {
    if (repeatDays.contains(day)) {
      repeatDays.remove(day);
    } else {
      repeatDays.add(day);
    }
  }

  void setTime(TimeOfDay tod) {
    if (tod != null) {
      final now = new DateTime.now();
      final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
      final format = DateFormat.jm(); //"6:00 AM"
      time = format.format(dt);
    }
  }

  DateTime nextTriggerTimestamp() {
    if (repeatDays.isEmpty) return null;

    final repeateDaysTemp = [];
    repeateDaysTemp.addAll(repeatDays);
    repeateDaysTemp.sort();
    final nowDateTime = new DateTime.now();
    final triggerDateTime = DateFormat('hh:mm a').parse(time);
    var triggerTodayTime = DateTime(nowDateTime.year, nowDateTime.month,
        nowDateTime.day, triggerDateTime.hour, triggerDateTime.minute);
    var includeToday = false;

    //Checking if trigger time is more than current time
    if (triggerTodayTime.difference(nowDateTime).inSeconds > 5) {
      //Fail safe check : trigger time should be at least 5 seconds more then the current time to make sure
      // , alarm doesn't ring immediately when set for today

      //when trigger time is more then current time, next trigger day can be == today, otherwise next trigger day must be > today
      includeToday = true;
    }
    final today = nowDateTime.weekday;
    final nextWeekday = repeateDaysTemp.firstWhere((element) {
          return includeToday ? (element + 1) >= today : (element + 1) > today;
        }, orElse: () => repeateDaysTemp[0]) +
        1;

//    var resultStamp = new DateTime(nowDateTime.year, nowDateTime.month,
//        nowDateTime.day, triggerTodayTime.hour, triggerTodayTime.minute);

    final daysToAdd = (nextWeekday - today + 7) % 7;
    if (daysToAdd > 0)
      triggerTodayTime = triggerTodayTime.add(Duration(
        days: daysToAdd,
      ));
    //when next trigger day is same as today and time has past now, schedule for next week
    if (nowDateTime.isAfter(triggerTodayTime))
      triggerTodayTime = triggerTodayTime.add(Duration(
        days: 7,
      ));
    return triggerTodayTime;
  }

  @override
  String toString() {
    return 'AlarmEntity{id: $id, title: $title, time: $time, repeatDays: $repeatDays, active: $active, gameName: $gameName, soundName: $soundName}';
  }

  void setId() {
    id = getUniqueId();
  }

  ValueKey getKey() {
    return ValueKey(id.toString() + title);
  }

  void setGame(value) {
    gameType = int.parse(value[0]);
    gameName = value[1];
  }

  void setSound(value) {
    soundName = value[1];
    soundFileUri = value[0];
  }
}
