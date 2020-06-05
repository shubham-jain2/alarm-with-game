import 'dart:convert';

import 'package:behend/entity/game_result.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';

class StatsProvider extends ChangeNotifier {
  int _crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount);


  double getcrowns() {

    return 0.5;
  }

List<int> calculateGraphData() {
  final date = new DateTime.now();
  final startOfYear = new DateTime(date.year, 1, 1, 0, 0);
  final firstMonday = startOfYear.weekday;
  final daysInFirstWeek = 8 - firstMonday;
  final diff = date.difference(startOfYear);
  var weeks = ((diff.inDays - daysInFirstWeek) / 7).ceil();



}


}

