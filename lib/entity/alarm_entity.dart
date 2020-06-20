import 'dart:convert';
import 'dart:math';

import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

  Color get gameColor => allGameColors[gameType];

  Color get shadeColor => allGameColors[gameType].withOpacity(0.15);

  String get gameIcon =>
      isReminder ? AppIcons.reminder : allGameImages[gameType];

  // UI Prespective
//  GameEntity game;
  List<String> allGameImages = [
    AppIcons.memory_path,
    AppIcons.easySort,
    AppIcons.smilesForMiles,
    AppIcons.knownColor,
    AppIcons.surpriseMe,
    AppIcons.reminder
  ];
  List<Color> allGameColors = [
    AppColor.appPinkColor,
    AppColor.appRedColor,
    AppColor.appBlueColor,
    AppColor.appAmberColor,
    AppColor.primaryColor,
    AppColor.appBlueColor
  ];

  AlarmEntity();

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

  void setalarmType(bool toReminder) {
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

    final DateFormat df = new DateFormat('hh:mm a');
    final triggerTime = df.parse(time);
    final nowStamp = new DateTime.now();
    var includeToday = false;

    //Checking if trigger time is more than current time
    if (triggerTime.hour > nowStamp.hour ||
        (triggerTime.hour == nowStamp.hour &&
            triggerTime.minute > nowStamp.minute + 1)) {
      //Fail safe check : trigger time should be at least 1 minute more then the current time to make sure, alarm doesn't ring immediately when set for today

      //when trigger time is more then current time, next trigger day can be == today, otherwise next trigger day must be > today
      includeToday = true;
    }
    final today = nowStamp.weekday;
    final nextWeekday = repeatDays.firstWhere((element) {
          return includeToday ? (element + 1) >= today : (element + 1) > today;
        }, orElse: () => repeatDays[0]) +
        1;

    var resultStamp = new DateTime(nowStamp.year, nowStamp.month, nowStamp.day,
        triggerTime.hour, triggerTime.minute);

    final daysToAdd = (nextWeekday - today + 7) % 7;
    if (daysToAdd > 0)
      resultStamp = resultStamp.add(Duration(
        days: daysToAdd,
      ));
    //when next trigger day is same as today and time has past now, schedule for next week
    if (nowStamp.isAfter(resultStamp))
      resultStamp = resultStamp.add(Duration(
        days: 7,
      ));
    return resultStamp;
  }

  @override
  String toString() {
    return 'AlarmEntity{id: $id, title: $title, time: $time, repeatDays: $repeatDays, active: $active, gameName: $gameName, soundName: $soundName}';
  }

  void setId() {
    id = getUniqueId();
  }

  ValueKey getKey(){
    return ValueKey(id);
  }
}
