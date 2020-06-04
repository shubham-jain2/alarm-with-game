import 'dart:isolate';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'entity/alarm_entity.dart';

//These functions should be called from the background events only, not from UI
void onAlarmTriggered(int alarmId) {
  final DateTime now = DateTime.now();
  final int isolateId = Isolate.current.hashCode;
  print(
      "[$now] Hello, world! isolate=$isolateId function='$onAlarmTriggered' alarm id = $alarmId");
  SharedPreferences.getInstance().then((value) {
    AppPreferenceUtil(pref: value);
    var tmp = AppPreferenceUtil().readBool(PreferenceKeys.overlay);
    print("show overlay $tmp");
    AlarmEntity entity = AlarmProvider().getAlarmById(alarmId);
    entity.id = alarmId;
    var bgChannel = MethodChannel("myBackgroundChannel");
    bgChannel.setMethodCallHandler((call) {
      if (call.method == "alarmCancelled") {
        var cancelAlarmId = call.arguments;
        onAlarmCancelled(cancelAlarmId);
      }
      return Future.value("ok");
    });
    bgChannel
        .invokeMethod(
            tmp ? "playAlarmFullScreen" : "playAlarmMin", entity.toJson())
        .then((value) {
//      Map val = value.cast<dynamic, dynamic>();
//      print(value);
    }).catchError((e) {
      print(e.toString());
    });
  });
}

void onAlarmAppear(int alarmId){
  scheduleNextAlarm(alarmId);
}

void onAlarmCancelled(int alarmId) {
  print("user cancelled an alarm with id $alarmId");
  //TODO update crown count here and other stuff
  scheduleNextAlarm(alarmId);
}

scheduleNextAlarm(int alarmId){
  //TODO this alarm has triggered, schedule again for one shot
  Duration duration = const Duration(seconds: 10);
  print("${DateTime.now()} schedule one shot alarm in $duration for alarm id $alarmId");
  AndroidAlarmManager.oneShot(duration, alarmId, onAlarmTriggered,
      wakeup: true);
}
