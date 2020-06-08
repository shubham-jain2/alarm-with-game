import 'package:behend/provider/setting_provider.dart';
import 'package:behend/provider/stats_provider.dart';
import 'package:behend/screen/setting_screen.dart';
import 'package:behend/screen/stats_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'alarm_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController _controller = PageController();
  int _currentIndex = 0;

//  List<Widget> _child = [AlarmScreen(), StatsScreen(), SettingScreen()];

  @override
  void initState() {
    super.initState();
    //https://stackoverflow.com/questions/49869873/flutter-update-widgets-on-resume
    SystemChannels.lifecycle.setMessageHandler((msg) {
      debugPrint('SystemChannels> $msg');
      if (msg == AppLifecycleState.resumed.toString()) setState(() {});
      return Future.value("ok");
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!AppPreferenceUtil().readBool(PreferenceKeys.isFreshPreviously)) {
      AppPreferenceUtil().writeString(PreferenceKeys.alarms,
          '[{"id": ${1},"title":"Levantarse","time":"08:00 AM","isReminder":false,"days":"[0,1,2,3,4]","isActive":true,"gameType":3},{"id":${2},"title":"Siesta Rapida","time":"03:00 PM","isReminder":false,"days":"[0,1,2,3,4]","isActive":false,"gameType":2},{"id":${3},"title":"Entrenar","time":"04:00 PM","isReminder":true,"days":"[0,2,4]","isActive":true,"gameType":1}]');
      AppPreferenceUtil().writeBool(PreferenceKeys.isFreshPreviously, true);
      AppPreferenceUtil().writeInt(PreferenceKeys.unigueId, 3);
    }

    return Consumer<SettingProvider>(
      builder: (context, s, child) {
        return Scaffold(
            backgroundColor: AppColor.appBackgroundColor,
//               appBar: PreferredSize(
//                 preferredSize: Size.fromHeight(50),
//                 child:  Center(
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 50.0, bottom: 20.0),
//                       child: Image.asset(AppImages.logo),
//                     )),
//               ),
            body: Container(
              decoration: _currentIndex == 2
                  ? BoxDecoration()
                  : BoxDecoration(gradient: getLinerGradient(s)),
              child: Stack(
                alignment: Alignment.topCenter,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0, bottom: 20.0),
                    child: Image.asset(AppImages.logo),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 100.0),
                    child: PageView(
                      physics: NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      controller: _controller,
                      children: [AlarmScreen(), StatsScreen(), SettingScreen()],
                    ),
                  ),
                ],
              ),
            ),
            // new
            bottomNavigationBar: Consumer<StatsProvider>(
              builder:
                  (BuildContext context, StatsProvider value, Widget child) {
                return BottomNavigationBar(
                  backgroundColor: AppColor.appBackgroundColor,
                  elevation: 0.0,
                  onTap: (index) {
                    if (index == 1) {
                      value.refreshData();
                    }
                    _controller.animateToPage(index,
                        duration: Duration(milliseconds: 200),
                        curve: Curves.ease);
                  },
                  currentIndex: _currentIndex,
                  items: [
                    BottomNavigationBarItem(
                        icon: Image.asset(AppIcons.alarmInactive),
                        activeIcon: Image.asset(AppIcons.alarmActive),
                        title: Text("")),
                    BottomNavigationBarItem(
                        icon: Image.asset(AppIcons.statsInActive),
                        activeIcon: Image.asset(AppIcons.statsActive),
                        title: Text("")),
                    BottomNavigationBarItem(
                        icon: Image.asset(AppIcons.settingInActive),
                        activeIcon: Image.asset(AppIcons.settingActive),
                        title: Text(""))
                  ],
                );
              },
            ));
      },
    );
  }
}

LinearGradient getLinerGradient(SettingProvider model) {
  return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.center,
      colors: [
        model.activateColorfulTheme
            ? AppColor.primaryColor
            : AppColor.appBackgroundColor,
        AppColor.appBackgroundColor
      ]);
}

Widget getAppBar(BuildContext context,
    {String title = "",
    bool showRightAction = false,
    Function onTapRightAction}) {
  return PreferredSize(
    preferredSize: Size.fromHeight(50),
    child: SafeArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.arrow_back,
              color: AppColor.appGreyColor,
            ),
          ),
          Text(
            title,
            style: AppFont.getCircular18Style(),
          ),
          if (showRightAction)
            GestureDetector(
              onTap: onTapRightAction,
              child: Padding(
                padding: EdgeInsets.only(right: 20.0),
                child: Container(
                  alignment: Alignment.center,
                  height: 30,
                  width: 60,
                  child: Text(
                    "Save",
                    style: AppFont.getRoboto12Style(color: Colors.white),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColor.primaryColor,
                  ),
                ),
              ),
            ),
          if (!showRightAction)
            SizedBox(
              width: 30,
            )
        ],
      ),
    ),
  );
}
