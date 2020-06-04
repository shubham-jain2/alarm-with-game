import 'package:behend/entity/game_result.dart';
import 'package:behend/game_helper.dart';
import 'package:flutter/material.dart';

class KnownColorProvider extends ChangeNotifier{
  int _currentScore = 4;
bool _isLastchance = false;

  int get currentScore => _currentScore;
  final List<KnowColor> _items = [
    KnowColor("Red", Colors.red, true),
    KnowColor("Black", Colors.black, true),
    KnowColor("Yellow", Colors.yellow, true),
    KnowColor("Blue", Colors.blue, true),
    KnowColor("Red", Colors.green, false),
    KnowColor("Black", Colors.red, false),
    KnowColor("Yellow", Colors.teal, false),
    KnowColor("Blue", Colors.grey, false),
    KnowColor("Grey", Colors.grey, true),
    KnowColor("Green", Colors.green, true),
    KnowColor("Orange", Colors.deepOrangeAccent, false),
    KnowColor("Orange", Colors.red, true),
  ];

  void initGame() {
    _items.shuffle();
  }

  int getTotalNumber() {
    return _items.length;
  }
  KnowColor getItem(int index) {
    return this._items[index];
  }

  void userSelected(bool answer, int at){
    if (this._items[at].answer == answer){
      _currentScore -= 1;
      this._isLastchance = false;
      if(_currentScore == 0){
        _saveScore();
      }
    }else{
      if (this._isLastchance) {
        _saveScore();
      }else{
        this._isLastchance = true;
        _currentScore += 1;
      }

    }
    notifyListeners();
  }

  void _saveScore() {

    updateScoreCard(GameResult(DateTime.now(), true, 4));
  }

}

class KnowColor {
  final String name;
  final Color color;
  final bool answer;

  KnowColor(this.name, this.color, this.answer);
}