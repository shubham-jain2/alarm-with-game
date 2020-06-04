import 'dart:convert';
import 'dart:math';

import 'package:behend/entity/game_result.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';

class EasySortProvider extends ChangeNotifier {

  List<int> card = [];
int _currentScore = 10;



  int get currentScore => _currentScore;

  void initGame() {
    for(int i = 0; i < 10; i++){
      card.add(Random().nextInt(2));
      
    }
  }

  void isSelected(bool right) {
    if (!( right && card.first.isOdd) && (!right && card.first.isEven)) {
      card.add(Random().nextInt(2));
      card.shuffle();

    }

    if (card.length == 0){

    }else{
      notifyListeners();
    }



  }

  void setCurrentScore(int index){
    _currentScore = card.length - index;
    //notifyListeners();
  }



}