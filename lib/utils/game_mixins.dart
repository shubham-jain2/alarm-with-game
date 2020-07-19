import 'package:behend/screen/alarm_end_screen.dart';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

class GameMixins extends Object {
  void doVibrationForWrong() =>
      Vibration.vibrate(duration: 100, amplitude: 2000);

  void doVibrationForCorrect() =>
      Vibration.vibrate(duration: 50, amplitude: 10);

  getPreferredSizeWidget() {}

  bool isEnding = false;

  gameEnd(BuildContext context) async {
    if (isEnding) return;
    isEnding = true;
    await Future.delayed(Duration(milliseconds: 500));
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (BuildContext context) {
      return AlarmEndScreen();
    }));
  }
}
