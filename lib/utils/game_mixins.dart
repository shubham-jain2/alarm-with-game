import 'package:vibration/vibration.dart';

class GameMixins extends Object {
  void doVibrationForWrong() =>
      Vibration.vibrate(duration: 100, amplitude: 2000);

  void doVibrationForCorrect() =>
      Vibration.vibrate(duration: 50, amplitude: 10);

  getPreferredSizeWidget() {}
}
