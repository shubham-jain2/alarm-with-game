import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:package_info/package_info.dart';

class SettingProvider extends ChangeNotifier {
  bool _weekendStreakActivated =
      AppPreferenceUtil().readBool(PreferenceKeys.weekendStreak);

  PackageInfo _packageInfo;

  String get appName => _packageInfo?.appName ?? "Behend Despertador";

  String get version => _packageInfo?.version ?? "1.0.0";

  var isOverlayEnabled = false;
  var isDndOn = false;

  void checkPermissions() async {
    isOverlayEnabled = await isOverlayPolicyAccessGranted;
    isDndOn = await isDndAccessGranted;
    if (_packageInfo == null) getAppInfo();
    notifyListeners();
    if (isDndOn) {
      await PlatformChannel.invokeMethod('setInterruptionFilter', 4);
    }
  }

  get isDndAccessGranted async {
    return await PlatformChannel.invokeMethod(
        'isNotificationPolicyAccessGranted');
  }

  // Check the application has access to change the overlay settings
  static Future<bool> get isOverlayPolicyAccessGranted async {
    return await PlatformChannel.invokeMethod('isOverlayPolicyAccessGranted');
  }

  void setDnd(bool value) async {
    final result = await PlatformChannel.invokeMethod('gotoDndPolicySettings');
    print("going to dnd settings $result");
  }

  void setOverlay(bool value) {
    PlatformChannel.invokeMethod('gotoOverlaySettings');
  }

  bool get weekendStreakActivated => _weekendStreakActivated;

  void setweekendStreakActivated(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.weekendStreak, value);
    _weekendStreakActivated = value;
    notifyListeners();
  }

  static bool get activateColorfulTheme => AppPreferenceUtil().readBool(PreferenceKeys.colorFulTheme);

  void activeColorfulTheme(bool value) {
    AppPreferenceUtil().writeBool(PreferenceKeys.colorFulTheme, value);
    notifyListeners();
  }

  void getAppInfo() async {
    _packageInfo = await PackageInfo.fromPlatform();
  }
}
