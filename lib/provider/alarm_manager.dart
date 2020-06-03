import 'package:behend/screen/games/easy_sort.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const int ALARM_ID = 99;

class AlarmManager extends ChangeNotifier {
  static const CHANNEL = "com.crinoid.behend.intentargs";
  static const platform = const MethodChannel(CHANNEL);
  var currentArgs = {};
  BuildContext navContext;

  get showAlarm => currentArgs["alarmId"] as int == ALARM_ID;

  Future<Map> _getIntentArgs() async =>
      await platform.invokeMethod('getIntentArgs');

  Future<Map> _getRingtoneList() async =>
      await platform.invokeMethod('getRingtoneList');

  void init(BuildContext context) {
    navContext = context;
    _getRingtoneList();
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

//  @override
//  void notifyListeners() {
//    if (showAlarm) {
//      Navigator.of(navContext).push(MaterialPageRoute(builder: (c) {
//        return EasySortScreen();
//      }));
//    }
//    super.notifyListeners();
//  }
}
