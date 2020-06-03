import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

const int ALARM_ID = 99;
class AlarmManager extends ChangeNotifier {
  static const CHANNEL = "com.crinoid.behend.intentargs";
  static const platform = const MethodChannel(CHANNEL);
  var currentArgs={};

  get showAlarm => currentArgs["alarmId"] as int == ALARM_ID;

  Future<Map> _getIntentArgs() async =>
      await platform.invokeMethod('getIntentArgs');

  void init() {
    _getIntentArgs().then((value) {
      print("got launched with $value");
      currentArgs = value;
//      notifyListeners();
    });
    platform.setMethodCallHandler((call) {
      if (call.method == "onNewIntent") {
        currentArgs = call.arguments;
        print("got new intent with ${call.arguments} $showAlarm");
      }
      notifyListeners();
      return Future.value("ok");
    });
  }
}
