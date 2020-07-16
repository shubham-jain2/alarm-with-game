import 'dart:isolate';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
    AlarmEntity entity = AlarmProvider.minimal().getAlarmById(alarmId);
    setAlarmWithSystem(entity);
    entity.id = alarmId;
    var bgChannel = MethodChannel("myBackgroundChannel");
    bgChannel.setMethodCallHandler((call) {
      if (call.method == "alarmCancelled") {
        var cancelAlarmId = call.arguments;
        onAlarmActionCancel(cancelAlarmId);
      }
      return Future.value("ok");
    });
    if (entity?.active ?? false) {
      bgChannel
          .invokeMethod(
              SettingProvider.isOverlay
                  ? "playAlarmFullScreen"
                  : "playAlarmMin",
              entity.toJson())
          .then((value) => print(value))
          .catchError((e) => print(e.toString()));
    } else {
      print("alarm is in active as set in settings");
    }
  });
}

void onAlarmActionCancel(int alarmId) {
  print("user cancel action for an alarm with id $alarmId");
  updateScoreCard(hasAdd: false);
}

Future<bool> setAlarmWithSystem(AlarmEntity alarm, {showToast = false}) async {
  if (alarm != null) {
    if (alarm.active) {
      return _scheduleAlarm(alarm, showToast: showToast);
    } else {
      return _cancelAlarm(alarm.id);
    }
  } else {
    return Future.error("invalid alarm data $alarm");
  }
}

String _convertSectoDay(int n) {
  int day = (n / (24 * 3600)).floor();

  n = n % (24 * 3600);
  int hour = (n / 3600).floor();

  n %= 3600;
  int minutes = (n / 60).floor();

  n %= 60;
  int seconds = n;

  var durationMsg = "";

  if (day > 0) {
    durationMsg += "${day} days ";
  }
  if (hour > 0) {
    durationMsg += "$hour hours ";
  }
  if (minutes > 0) {
    durationMsg += "$minutes minutes ";
  }
  if (seconds > 0) {
    durationMsg += "$seconds seconds ";
  }

  return durationMsg;
}

Future<bool> _scheduleAlarm(AlarmEntity alarm, {showToast = false}) async {
  if (alarm == null) return Future.error("alarm should not be null");
  final scheduleTimestamp = alarm.nextTriggerTimestamp();
  print("scheduling at $scheduleTimestamp $alarm");
  final result = await AndroidAlarmManager.oneShotAt(
      scheduleTimestamp, alarm.id, onAlarmTriggered,
      wakeup: true, exact: true, allowWhileIdle: true);

  if (result) {
    if (showToast ?? false) {
      final difference = scheduleTimestamp.difference(DateTime.now());
      var durationMsg =
          _convertSectoDay((difference.inMilliseconds / 1000).floor());

      Fluttertoast.showToast(
        msg: 'Alarm set for ${durationMsg}from now',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIos: 1,
      );
    }
  }
//      await AndroidAlarmManager.oneShot(
//          Duration(seconds: 10), alarm.id, onAlarmTriggered);
  print(
      "scheduling of alarm with id ${alarm.id} ${result ? "succeeded" : "failed"}");

  return result;
}

Future<bool> _cancelAlarm(int alarmId) async {
  final result = await AndroidAlarmManager.cancel(alarmId);
  print(
      "cancelling of alarm with id $alarmId ${result ? "succeeded" : "failed"}");

  return result;
}
