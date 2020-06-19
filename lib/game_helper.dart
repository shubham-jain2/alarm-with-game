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


    // set for week
    var currentWeekCrown = AppPreferenceUtil().readInt(PreferenceKeys.weeklyCrown);
    if (getCurrentWeek() != AppPreferenceUtil().readInt(PreferenceKeys.currentWeek)) {
      currentWeekCrown = 0;
      AppPreferenceUtil().writeInt(PreferenceKeys.currentWeek, getCurrentWeek());
    }

    final crowns = AppPreferenceUtil().readInt(PreferenceKeys.crownCount);
    //final weekCrowns = Random().nextBool();
    final newCrowns = hasAdd ? (crowns + 1) : (crowns - 1);
    currentWeekCrown = hasAdd ? (currentWeekCrown + 1) : (currentWeekCrown -1);


    List<ScoreCard> card = getScoreCard();
    final scoreCard = ScoreCard(
        DateTime.utc(now.year, now.month, now.day), max(currentWeekCrown, 0));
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
    AppPreferenceUtil().writeInt(PreferenceKeys.weeklyCrown,  max(currentWeekCrown, 0));
    print(jsonEncode(temp));
  //}
}

 int getCurrentWeek() {
   var now = new DateTime.now();

   // set it to feb 10th for testing
   //now = now.add(new Duration(days:7));

   int today = now.weekday;


   // ISO week date weeks start on monday
   // so correct the day number
   var dayNr = (today + 6) % 7;

   // ISO 8601 states that week 1 is the week
   // with the first thursday of that year.
   // Set the target date to the thursday in the target week
   var thisMonday = now.subtract(new Duration(days:(dayNr)));
   var thisThursday = thisMonday.add(new Duration(days:3));

   // Set the target to the first thursday of the year
   // First set the target to january first
   var firstThursday = new DateTime(now.year, DateTime.january, 1);

   if(firstThursday.weekday != (DateTime.thursday))
   {
     firstThursday = new DateTime(now.year, DateTime.january, 1 + ((4 - firstThursday.weekday) + 7) % 7);
   }

   // The weeknumber is the number of weeks between the
   // first thursday of the year and the thursday in the target week
   var x = thisThursday.millisecondsSinceEpoch - firstThursday.millisecondsSinceEpoch;
   var weekNumber = x.ceil() / 604800000; // 604800000 = 7 * 24 * 3600 * 1000

return weekNumber.ceil();
  // print("This week is week #${weekNumber.ceil()}");
}