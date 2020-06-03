import 'package:behend/entity/game_result.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/material.dart';

class StatsProvider extends ChangeNotifier {
  int _crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount);
 // List<GameResult>

  double getcrowns() {

    final date = DateTime.now();
    return (DateTime(date.year, date.month + 1, 0).day/date.day);


  }


}

