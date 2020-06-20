import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dnd/flutter_dnd.dart';
import 'package:package_info/package_info.dart';

class SettingProvider extends ChangeNotifier {
  bool _weekendStreakActivated =
      AppPreferenceUtil().readBool(PreferenceKeys.weekendStreak);
  bool _activateColorfulTheme =
      !AppPreferenceUtil().readBool(PreferenceKeys.colorFulTheme);
  String appName = "";
  String version = "";

  SettingProvider() {
    checkSystemDnd();
  }

  static bool get isOverlay =>
      AppPreferenceUtil().readBool(PreferenceKeys.overlay);

  bool get isDndOn => AppPreferenceUtil().readBool(PreferenceKeys.offDND);

  void setDnd(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.offDND, value);
    checkSystemDnd(attemptPermission: true);
    notifyListeners();
  }

  Future<void> checkSystemDnd(
      {bool attemptPermission = false, bool resetPreference = false}) async {
    //TODO remove this return
    return;
    if (isDndOn) {
      if (await FlutterDnd.isNotificationPolicyAccessGranted) {
        await FlutterDnd.setInterruptionFilter(
            FlutterDnd.INTERRUPTION_FILTER_ALARMS);
      } else {
        if (resetPreference) {
          AppPreferenceUtil().writeBool(PreferenceKeys.offDND, false);
//          notifyListeners();
        }
        //TODO should show a dialog explaining how to enable
        if (attemptPermission) FlutterDnd.gotoPolicySettings();
      }
    } else {}
  }

//  bool get isOverlay => _isOverlay;

  void setOverlay(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.overlay, value).then((val) {
      print("${PreferenceKeys.overlay} '$value' ${val ? "" : "not"} saved");
    });
//    _isOverlay = value;
    notifyListeners();
  }

  bool get weekendStreakActivated => _weekendStreakActivated;

  void setweekendStreakActivated(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.weekendStreak, value);
    _weekendStreakActivated = value;
    notifyListeners();
  }

  bool get activateColorfulTheme => _activateColorfulTheme;

  void activeColorfulTheme(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.colorFulTheme, !value);
    _activateColorfulTheme = value;
    notifyListeners();
  }

  void getappInfo() {
    if (version == "") {
      PackageInfo.fromPlatform().then((PackageInfo packageInfo) {
        appName = packageInfo.appName;
        version = packageInfo.version;
        notifyListeners();
      });
    }
  }
}
