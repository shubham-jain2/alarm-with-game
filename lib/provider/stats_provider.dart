import 'package:behend/entity/game_result.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class StatsProvider extends ChangeNotifier {
  int crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount) ?? 0;
  DateTime _now = DateTime.now();

  DateTime get now => _now;
  List<DateTime> _currentWeekDate;
  List<int> dateWiseCrown;
  List<ScoreCard> _scoreCard = getScoreCard();

  List<DateTime> get currentWeekDate => _currentWeekDate;
  bool notifyFormNow = false;

  double getcrowns() {
    return 0.5;
  }

  void refreshData() {
    _scoreCard = getScoreCard();
    crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount) ?? 0;
    notifyListeners();
  }

  void _calculateGraphData() {

    var year = _now.year;
    var month = _now.month;
    var weekday = _now.weekday -
        1; // 0 == Monday .. 6 == Sunday  for 0 = Sunday use _now.weekday - 1 .
    var day = _now.day - weekday;
    _currentWeekDate = [
      for (var i = 0; i < 7; i++) DateTime.utc(year, month, day + i)
    ];
    dateWiseCrown = _currentWeekDate
        .map((e) => _scoreCard
            .firstWhere((element) => element.playingDate == e,
                orElse: () => ScoreCard(e,0))
            .crowns)
        .toList();
//    for (int i = 1; i<dateWiseCrown.length; i++) {
//      if (dateWiseCrown[i]== 0 && currentWeekDate[i].day < DateTime.now().day) {
//        dateWiseCrown[i] = dateWiseCrown[i-1];
//      }
//    }

if(notifyFormNow) {
  notifyListeners();
}
  }

  void changeWeekToPrevious(bool next, {bool needNotify = true}) {
    if (_currentWeekDate != null) {
      final currentMonth = _now.month;
      if (_currentWeekDate.last.month != currentMonth && !next) {
        _now = _currentWeekDate.last;
      }else if(_currentWeekDate.first.month != currentMonth && next) {
        _now = _currentWeekDate.first;
      }else{
        _now = next
            ? _currentWeekDate.first.subtract(Duration(days: 1))
            : _currentWeekDate.last.add(Duration(days: 1));
      }


    }

      _calculateGraphData();


  }

  void onChangeMonth(int index) {
    _now = DateTime.utc(_now.year, index + 1, _now.day);
    _calculateGraphData();
  }

  int getMaxValue() {

   double item =   max(
       dateWiseCrown
           .reduce((curr, next) => curr > next ? curr : next)
           .toDouble(),
       5.0);


    dateWiseCrown.reduce(max);
  }
}
