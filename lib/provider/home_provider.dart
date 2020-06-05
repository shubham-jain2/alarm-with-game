import 'package:behend/screen/alarm_screen.dart';
import 'package:behend/screen/setting_screen.dart';
import 'package:behend/screen/stats_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomeProvider extends ChangeNotifier {
  int  _currentIndex = 0;
  List<Widget> _child = [AlarmScreen(), StatsScreen(), SettingScreen()];


  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
notifyListeners();
  }




 Widget get child => _child[_currentIndex];

  List<Widget> getChilds() {
    return _child;
  }
}