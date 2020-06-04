import 'dart:convert';

import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';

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

 updateScoreCard(GameResult result) {

  List<ScoreCard> card = getScoreCard();
  if (card.isEmpty) {
    card = [ScoreCard(result.playingDate, [result])];
  }else{
    ScoreCard item = card.firstWhere((element) => element.playingDate == result.playingDate, orElse: () => null);
    if (item != null){
      item.games.add(result);
    }else{
      card.add(ScoreCard(result.playingDate, [result]));
    }
  }

  final temp = card.isNotEmpty
      ? card.map((v) => v.toJson()).toList()
      : null;
  AppPreferenceUtil().writeString(PreferenceKeys.result, jsonEncode(temp));
  print(jsonEncode(temp));
}