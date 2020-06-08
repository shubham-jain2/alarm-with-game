import 'dart:convert';
import 'dart:math';

import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';

import 'entity/game_result.dart';

List<ScoreCard> getScoreCard() {
  if (AppPreferenceUtil().readString(PreferenceKeys.result).isEmpty){
    return [];
  }
  List<ScoreCard> items =  AppPreferenceUtil().readString(PreferenceKeys.result) != null
      ? List<ScoreCard>.from(
      jsonDecode(AppPreferenceUtil().readString(PreferenceKeys.result)).map((it) => ScoreCard.fromJsonMap(it)))
      : [];
return items;
}

 updateScoreCard({bool hasAdd}) {
  //for (int i = 0; i < 8; i++) {
    //6 is for June change value as per your requirement
    final now = DateTime.now();
    final crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount);
    //final hasAdd = Random().nextBool();
    final newCrowns = hasAdd ? (crowns + 1) : (crowns - 1);
    List<ScoreCard> card = getScoreCard();
    final scoreCard = ScoreCard(
        DateTime.utc(now.year, now.month, now.day), max(newCrowns, 0));
    if (card.isNotEmpty) {
      card.removeWhere((element) =>
      element.playingDate == scoreCard.playingDate);
      card.add(scoreCard);
    } else {
      card = [scoreCard];
    }

    final temp = card.isNotEmpty
        ? card.map((v) => v.toJson()).toList()
        : null;
    AppPreferenceUtil().writeString(PreferenceKeys.result, jsonEncode(temp));
    AppPreferenceUtil().writeInt(PreferenceKeys.crownCount, max(newCrowns, 0));
    print(jsonEncode(temp));
  //}
}

