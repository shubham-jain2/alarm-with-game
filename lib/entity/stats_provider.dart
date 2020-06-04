import 'dart:convert';

import 'package:behend/entity/game_result.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';

class StatsProvider extends ChangeNotifier {
  int _crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount);
  List<ScoreCard> results = AppPreferenceUtil().readString(PreferenceKeys.result) != null
      ? List<ScoreCard>.from(
     jsonDecode(AppPreferenceUtil().readString(PreferenceKeys.result)).map((it) => ScoreCard.fromJsonMap(it)))
      : null;

  double getcrowns() {
    final date = DateTime.now();
    return (DateTime(date.year, date.month + 1, 0).day/date.day);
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

