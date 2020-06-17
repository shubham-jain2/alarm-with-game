import 'dart:math';

import 'package:behend/entity/game_result.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/screen/games/game_mixins.dart';
import 'package:flutter/material.dart';

class KnownColorProvider extends ChangeNotifier with GameMixins {
  int _currentScore = 7;
  bool _isLastchance = false;
  int _addedCard = 7;
  bool isShuffled = false;

  int get currentScore => _currentScore;
  final List<KnowColor> _items = [
    KnowColor("Red", Colors.red, true),
    KnowColor("Black", Colors.black, true),
    KnowColor("Purple", Colors.indigo, false),
    KnowColor("Orange", Colors.blue, true),
    KnowColor("Yellow", Colors.yellow, true),
    KnowColor("Blue", Colors.blue, true),
    KnowColor("Red", Colors.green, false),
    KnowColor("Black", Colors.red, false),
    KnowColor("Yellow", Colors.teal, false),
    KnowColor("Blue", Colors.grey, false),
    KnowColor("Green", Colors.green, true),
    KnowColor("Orange", Colors.deepOrangeAccent, true),
    KnowColor("Yellow", Colors.teal, false),
    KnowColor("Indigo", Colors.purple, false),
    KnowColor("Purple", Colors.purple, true),
    KnowColor("Indigo", Colors.indigo, true),
    KnowColor("Grey", Colors.grey, true),
    KnowColor("Yellow", Colors.yellow, true),
    KnowColor("Blue", Colors.blue, true),
    KnowColor("Red", Colors.green, false),
    KnowColor("Black", Colors.red, false),
    KnowColor("Yellow", Colors.teal, false),
    KnowColor("Blue", Colors.grey, false),
    KnowColor("Green", Colors.green, true),
    KnowColor("Orange", Colors.deepOrangeAccent, true),
    KnowColor("Yellow", Colors.teal, false),

  ];

  void initGame() {
    _items.shuffle();
    _items.shuffle(Random());
    isShuffled = true;
  }

  int getTotalNumber() {
    return _items.length;
  }

  KnowColor getItem(int index) {
    return this._items[index];
  }

  void userSelected(bool answer, int at, BuildContext context) {
    if (this._items[at].answer == answer) {
      doVibrationForCorrect();
      _currentScore -= 1;
      this._isLastchance = false;
      if (_currentScore == 0) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => AlarmEndScreen()));
        return;
      }
    } else {
      doVibrationForWrong();
      if (_addedCard == 12) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => AlarmEndScreen()));
      } else {
        _currentScore += 1;
        _addedCard += 1;


      }
    }
    print("This is added card $_addedCard");
    notifyListeners();
  }
}

class KnowColor {
  final String name;
  final Color color;
  final bool answer;

  KnowColor(this.name, this.color, this.answer);
}
