import 'dart:math';

import 'package:behend/entity/game_result.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:flutter/material.dart';

class KnownColorProvider extends ChangeNotifier with GameMixins {
  int _currentScore = 7;
  bool _isLastchance = false;
  int _addedCard = 7;
  bool isShuffled = false;

  int get currentScore => _currentScore;
  final List<KnowColor> _items = [
    KnowColor("Rojo", Colors.red, true),
    KnowColor("Negro", Colors.black, true),
    KnowColor("Morado", Colors.indigo, false),
    KnowColor("Orange", Colors.blue, true),
    KnowColor("Amarillo", Colors.yellow, true),
    KnowColor("Azul", Colors.blue, true),
    KnowColor("Rojo", Colors.green, false),
    KnowColor("Negro", Colors.red, false),
    KnowColor("Amarillo", Colors.teal, false),
    KnowColor("Azul", Colors.grey, false),
    KnowColor("Verde", Colors.green, true),
    KnowColor("Orange", Colors.deepOrangeAccent, true),
    KnowColor("Amarillo", Colors.teal, false),
    KnowColor("Índigo", Colors.purple, false),
    KnowColor("Morado", Colors.purple, true),
    KnowColor("Índigo", Colors.indigo, true),
    KnowColor("Gris", Colors.grey, true),
    KnowColor("Amarillo", Colors.yellow, true),
    KnowColor("Azul", Colors.blue, true),
    KnowColor("Rojo", Colors.green, false),
    KnowColor("Negro", Colors.red, false),
    KnowColor("Amarillo", Colors.teal, false),
    KnowColor("Azul", Colors.grey, false),
    KnowColor("Verde", Colors.green, true),
    KnowColor("Orange", Colors.deepOrangeAccent, true),
    KnowColor("Amarillo", Colors.teal, false),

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
