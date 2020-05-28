import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';


class SettingProvider extends ChangeNotifier {

bool _isDndOn = AppPreferenceUtil().readBool(PreferenceKeys.offDND);
bool _isOverlay = AppPreferenceUtil().readBool(PreferenceKeys.overlay);
bool _weekendStreakActivated = AppPreferenceUtil().readBool(PreferenceKeys.weekendStreak);
bool _activateColorfulTheme = AppPreferenceUtil().readBool(PreferenceKeys.colorFulTheme);

bool get isDndOn => _isDndOn;

void setDnd(bool value) {
  _isDndOn = value;
  AppPreferenceUtil().writeBool(PreferenceKeys.offDND, value);
  notifyListeners();
}

bool get isOverlay => _isOverlay;

void setOverlay(bool value) {
  AppPreferenceUtil().writeBool(PreferenceKeys.overlay, value);
  _isOverlay = value;
  notifyListeners();
}

bool get weekendStreakActivated => _weekendStreakActivated;

void  setweekendStreakActivated(bool value) {
  AppPreferenceUtil().writeBool(PreferenceKeys.weekendStreak, value);
  _weekendStreakActivated = value;
  notifyListeners();
}

bool get activateColorfulTheme => _activateColorfulTheme;

 void activeColorfulTheme(bool value) {
   AppPreferenceUtil().writeBool(PreferenceKeys.colorFulTheme, value);
  _activateColorfulTheme = value;
  notifyListeners();
}


}