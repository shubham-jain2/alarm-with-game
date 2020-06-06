import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:package_info/package_info.dart';

class SettingProvider extends ChangeNotifier {
  bool _isDndOn = AppPreferenceUtil().readBool(PreferenceKeys.offDND);
  bool _weekendStreakActivated =
      AppPreferenceUtil().readBool(PreferenceKeys.weekendStreak);
  bool _activateColorfulTheme =
      !AppPreferenceUtil().readBool(PreferenceKeys.colorFulTheme);
  String appName = "";
  String version = "";

  static bool get isOverlay =>
      AppPreferenceUtil().readBool(PreferenceKeys.overlay);

  bool get isDndOn => _isDndOn;

  void setDnd(bool value) {
    _isDndOn = value;
    AppPreferenceUtil().writeBool(PreferenceKeys.offDND, value);
    notifyListeners();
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
