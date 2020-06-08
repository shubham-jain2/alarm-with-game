import 'package:behend/background_alarm_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const int ALARM_ID = 99;

class AlarmManager extends ChangeNotifier {
  static const CHANNEL = "com.crinoid.behend.intentargs";
  static const platform = const MethodChannel(CHANNEL);
  var currentArgs = {};
  BuildContext navContext;
  Map<String, dynamic> _ringtones;


  Map<String, dynamic> get ringtones => _ringtones;

  get showAlarm => currentAlarmId > 0;

  get currentAlarmId => ((currentArgs["alarmId"] as int) ?? -1);

  Future<Map> _getIntentArgs() async =>
      await platform.invokeMethod('getIntentArgs');

  Future<Map> getRingtoneList() async =>
      await platform.invokeMethod('getRingtoneList');

  //Don't call this
  static playRingtone(String ringtoneUri) async =>
      await platform.invokeMethod('playRingtone', ringtoneUri);

  static stopRingtone() async => await platform.invokeMethod('stopRingtone');

  void init(BuildContext context) {
    navContext = context;
//    getRingtoneList().then((value) => print(value));
    _getIntentArgs().then((value) {
      print("got launched with $value");
      currentArgs = value;
      _handleIntent();
      notifyListeners();
    });
    platform.setMethodCallHandler((call) {
      if (call.method == "onNewIntent") {
        currentArgs = call.arguments;
        _handleIntent();
        print("got new intent with ${call.arguments} show alarm now $showAlarm");
      }
      notifyListeners();
      return Future.value("ok");
    });
  }

  _handleIntent() {
//    if (showAlarm)
//      onAlarmAppear(currentAlarmId);
  }

  Future<void> getRingtones() async {
    if (_ringtones == null) {
      final items = await getRingtoneList();
      _ringtones = Map<String, dynamic>.from(items);
      notifyListeners();
    }

  }


}
