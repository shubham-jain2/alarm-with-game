

import 'dart:convert';
import 'dart:math';

import 'package:behend/entity/game_entity.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';

class AlarmEntity {
  int id;
  String title;
  String time = "07:00 AM";
  bool isReminder = false;
  List<int> repeatDays = [];//0 monday .... 6 sunday
  bool active = true;
  int gameType = 5; //  0 memory path, 1 easy sort, 2 smiles fo miles, 3 known color, 4 Surprise me , 5 is reminder
  String gameName;

  String soundFileUri;
  String soundName;

  // UI Prespective
  GameEntity game;
  List<String> gameImages = [AppIcons.memory_path, AppIcons.easySort, AppIcons.smilesForMiles, AppIcons.knownColor, AppIcons.surpriseMe, AppIcons.reminder];
  List<Color> gameColor = [AppColor.appPinkColor, AppColor.appRedColor, AppColor.appBlueColor, AppColor.appAmberColor, AppColor.primaryColor, AppColor.appBlueColor];

AlarmEntity();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id == null ? getUniqueId() : this.id;
    data['title'] = this.title;
    data['time'] = this.time;
    data['isReminder'] = this.isReminder;
    data['days'] = jsonEncode(this.repeatDays);
      data['isActive'] = this.active;
      data['gameType'] = this.gameType;
      data['gameName'] = this.gameName;
      data['soundName'] = this.soundName;
      data['soundType'] = this.soundFileUri;
    return data;
  }

  AlarmEntity.fromJson(Map<String, dynamic> parsedJson) {
    this.id = parsedJson['id'];
    this.title = parsedJson['title'];
    this.time = parsedJson['time'];
    this.isReminder = parsedJson['isReminder'];

    this.repeatDays = ((json.decode(parsedJson['days'])) as List<dynamic>).map((e) => e as int).toList();
    repeatDays.sort();
    this.active = parsedJson['isActive'];
    this.gameType = parsedJson['gameType'];
    this.gameName = parsedJson['gameName'];
    this.soundName = parsedJson['soundName'];
    this.soundFileUri = parsedJson['soundType'].toString();
    if (gameType == 5) {
      final type = Random().nextInt(4);
      game = GameEntity(gameImages[gameType], gameColor[type]  ,
          gameColor[type].withOpacity(0.15));
    }else{
      game = GameEntity(gameImages[gameType], gameColor[gameType],
          gameColor[gameType].withOpacity(0.15));
    }




  }

  int getUniqueId() {
    final id = (AppPreferenceUtil().readInt(PreferenceKeys.unigueId) ?? 4) + 1;
    AppPreferenceUtil().writeInt(PreferenceKeys.unigueId, id);
    return id;

  }



}

