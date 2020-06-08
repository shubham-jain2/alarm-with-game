import 'dart:isolate';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'entity/alarm_entity.dart';

//This function should be called from the background events only, not from UI
void onAlarmTriggered(int alarmId) {
  final DateTime now = DateTime.now();
  final int isolateId = Isolate.current.hashCode;
  print("[$now] onAlarmTriggered isolate=$isolateId alarm id = $alarmId");

  SharedPreferences.getInstance().then((value) async {
    await value.reload();
    AppPreferenceUtil(pref: value);
    scheduleNextAlarm(alarmId);
    AlarmEntity entity = AlarmProvider.manual().getAlarmById(alarmId);
    entity.id = alarmId;
    var bgChannel = MethodChannel("myBackgroundChannel");
    bgChannel.setMethodCallHandler((call) {
      if (call.method == "alarmCancelled") {
        var cancelAlarmId = call.arguments;
        onAlarmActionCancel(cancelAlarmId);
      }
      return Future.value("ok");
    });
    bgChannel
        .invokeMethod(
            SettingProvider.isOverlay ? "playAlarmFullScreen" : "playAlarmMin",
            entity.toJson())
        .then((value) {})
        .catchError((e) {
      print(e.toString());
    });
  });
}

void onAlarmActionCancel(int alarmId) {
  print("user cancel action for an alarm with id $alarmId");
  updateScoreCard(hasAdd: false);
  //TODO update crown count here and other stuff
}

scheduleNextAlarm(int alarmId) {
  //TODO alarm provider can be user in a better way
  return scheduleAlarm(AlarmProvider.manual().getAlarmById(alarmId));
}

Future<bool> scheduleAlarm(AlarmEntity alarm) async {
  if (alarm == null) return Future.error("alarm should not be null");
  final scheduleTimestamp = alarm.nextTriggerTimestamp();
  print("scheduling at $scheduleTimestamp $alarm");
  final result = await AndroidAlarmManager.oneShotAt(
      scheduleTimestamp, alarm.id, onAlarmTriggered,
      wakeup: true, exact: true);

//      await AndroidAlarmManager.oneShot(
//          Duration(seconds: 10), alarm.id, onAlarmTriggered);
  print(
      "scheduling of alarm with id ${alarm.id} ${result ? "succeeded" : "failed"}");

  return result;
}

Future<bool> cancelAlarm(int alarmId) async {
  final result = await AndroidAlarmManager.cancel(alarmId);
  print(
      "cancelling of alarm with id $alarmId ${result ? "succeeded" : "failed"}");

  return result;
}
