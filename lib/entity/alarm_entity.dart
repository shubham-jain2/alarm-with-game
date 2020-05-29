

import 'dart:convert';

import 'package:behend/entity/game_entity.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class AlarmEntity {
  String id;
  String title;
  String time = "07:00 AM";
  bool isReminder = false;
  List<int> repeatDays = [];//0 monday .... 6 sunday
  bool active;
  int gameType; // 0 memory path, 1 easy sort, 2 smiles fo miles, 3 known color, 4 Surprise me

  // UI Prespective
  GameEntity game;
  List<String> gameImages = [AppIcons.memory_path, AppIcons.easySort, AppIcons.smilesForMiles, AppIcons.knownColor, AppIcons.surpriseMe];
  List<Color> gameColor = [AppColor.appPinkColor, AppColor.appRedColor, AppColor.appBlueColor, AppColor.appYellowColor, AppColor.primaryColor];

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
    return data;
  }

  AlarmEntity.fromJson(Map<String, dynamic> json) {
    this.id = json['id'];
    this.title = json['title'];
    this.time = json['time'];
    this.isReminder = json['isReminder'];
    (jsonDecode(json['days']) as List<dynamic>).map((e) => repeatDays.add(e));
    this.active = json['isActive'];
    this.gameType = json['gameType'];
    game = GameEntity(gameImages[gameType], gameColor[gameType], gameColor[gameType].withOpacity(0.3));





  }

}

