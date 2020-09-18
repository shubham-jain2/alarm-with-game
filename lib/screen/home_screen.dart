import 'dart:math';

import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/setting_screen.dart';
import 'package:behend/screen/stats_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/app_strings.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_statusbarcolor/flutter_statusbarcolor.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';

import 'alarm_screen.dart';
import 'base/app_screen_state.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends AppScreenState<HomeScreen> {
  PageController _controller = PageController();
  int _currentIndex = 0;

//  List<Widget> _child = [AlarmScreen(), StatsScreen(), SettingScreen()];

  static GlobalKey<AlarmScreenState> alarmScreenKey = GlobalKey();
  GlobalKey<StatsIconState> statsScreenKey = GlobalKey();
  GlobalKey<SettingIconState> settingScreenKey = GlobalKey();

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {}
  }

  @override
  void initState() {
    super.initState();
    SystemChannels.lifecycle.setMessageHandler((msg) {
      debugPrint('_HomeScreenState SystemChannels> $msg');
      if (msg == AppLifecycleState.resumed.toString()) {
        FlutterStatusbarcolor.setStatusBarWhiteForeground(
            SettingProvider.activateColorfulTheme);
      }
      return Future.value("Ok");
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!AppPreferenceUtil().readBool(PreferenceKeys.isFreshPreviously)) {
      AppPreferenceUtil().writeString(
          PreferenceKeys.alarms,
          '[{"id": ${1},"title":"Levantarse","time":"08:00 AM","isReminder":false,"days":"[0,1,2,3,4]","isActive":false,"gameType":3,"gameName":"${AppStrings.gameTitles[3]}","sortOrder":0}'
          ',{"id":${2},"title":"Siesta Rapida","time":"03:00 PM","isReminder":false,"days":"[0,1,2,3,4]","isActive":false,"gameType":2,"gameName":"${AppStrings.gameTitles[2]}","sortOrder":1}'
          ',{"id":${3},"title":"Entrenar","time":"04:00 PM","isReminder":true,"days":"[0,2,4]","isActive":false,"gameType":1,"gameName":"${AppStrings.gameTitles[1]}","sortOrder":2}]');
      AppPreferenceUtil().writeBool(PreferenceKeys.isFreshPreviously, true);
      AppPreferenceUtil().writeInt(PreferenceKeys.unigueId, 3);
    }

    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      body: Container(
        decoration: _currentIndex == 2
            ? BoxDecoration()
            : BoxDecoration(gradient: getLinerGradient()),
        child: PageView(
          physics: NeverScrollableScrollPhysics(),
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          controller: _controller,
          children: [
            AlarmScreen(() {
              // process stats
              showStatsToolTip();
            }, alarmScreenKey),
            StatsScreen(),
            SettingScreen()
          ],
        ),
      ),
      // new
      bottomNavigationBar: SizedBox(
        height: 54.0,
        child: BottomNavigationBar(
          backgroundColor: AppColor.appBackgroundColor,
          elevation: 0.0,
          onTap: (index) {
            FlutterStatusbarcolor.setStatusBarWhiteForeground(
                index != 2 && SettingProvider.activateColorfulTheme);
            if (index != 2) {
              SystemChannels.lifecycle.setMessageHandler((msg) {
                debugPrint('_HomeScreenState SystemChannels> $msg');
                if (msg == AppLifecycleState.resumed.toString()) {
                  FlutterStatusbarcolor.setStatusBarWhiteForeground(
                      SettingProvider.activateColorfulTheme);
                }
                return Future.value("Ok");
              });
            }
            _controller.animateToPage(index,
                duration: Duration(milliseconds: 200), curve: Curves.ease);
          },
          currentIndex: _currentIndex,
          items: [
            BottomNavigationBarItem(
                icon: Image.asset(AppIcons.alarmInactive),
                activeIcon: Image.asset(AppIcons.alarmActive),
                title: SizedBox(
                  height: 0,
                )),
            BottomNavigationBarItem(
                icon: ShowCaseWidget(
                  builder: Builder(
                    builder: (context) => StatsIcon(statsScreenKey),
                  ),
                  onFinish: () {
                    showStatsToolTip();
                  },
                ),
                activeIcon: Image.asset(AppIcons.statsActive),
                title: SizedBox(
                  height: 0,
                )),
            BottomNavigationBarItem(
                icon: ShowCaseWidget(
                  builder: Builder(
                    builder: (context) => SettingIcon(settingScreenKey),
                  ),
                  onFinish: () {
                    alarmScreenKey.currentState.showGoodLuckShowCase();
                  },
                ),
                activeIcon: Image.asset(AppIcons.settingActive),
                title: SizedBox(
                  height: 0,
                ))
          ],
        ),
      ),
    );
  }

  void onTapItem(int index) {}

  static void showToolTip() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 2), () {
        // startShowCase([/*statsSCKey*/ stettingSCKey]);
      });
    });
  }

  void showStatsToolTip() {
    if (!AppPreferenceUtil().readBool(PreferenceKeys.statsMessageShown)) {
      statsScreenKey.currentState.showToolTip();
    } else if (!AppPreferenceUtil()
        .readBool(PreferenceKeys.settingsMessageShown)) {
      settingScreenKey.currentState.showToolTip();
    } else if (!AppPreferenceUtil()
        .readBool(PreferenceKeys.goodLuckMessageShown)) {
      alarmScreenKey.currentState.showGoodLuckShowCase();
    }
  }
}

class SettingIcon extends StatefulWidget {
  SettingIcon(GlobalKey<SettingIconState> settingScreenKey)
      : super(key: settingScreenKey);

  @override
  State<StatefulWidget> createState() {
    return SettingIconState();
  }
}

class SettingIconState extends AppScreenState<SettingIcon> {
  GlobalKey stettingSCKey = GlobalKey();
  GlobalKey itemKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Showcase.withWidget(
          animationDuration: Duration(milliseconds: 700),
          disableAnimation: true,
          key: stettingSCKey,
          height: 100,
          width:
              constraints.maxWidth + MediaQuery.of(context).size.width * 0.24,
          overlayColor: Colors.transparent,
          overlayOpacity: 0.0,
          container: Container(
            padding: EdgeInsets.only(right: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColor.showCaseBackgroundColor,
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          spreadRadius: 4,
                          blurRadius: 10,
                          offset: Offset(0, 0), // changes position of shadow
                        ),
                      ]),
                  child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        AppStrings.settingMessage,
                        textAlign: TextAlign.center,
                        style: AppFont.getCircular14Style(
                            color: AppColor.showTextColor, isBold: true),
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 25.0),
                  child: Transform.rotate(
                    angle: 90 * pi / 90,
                    child: Image.asset(
                      AppIcons.arrowDropUpBlack,
                      color: AppColor.showCaseBackgroundColor,
                      scale: 1.9,
                    ),
                  ),
                ),
              ],
            ),
          ),
          /*shapeBorder: ,
                    showcaseBackgroundColor:,
                    descTextStyle: ,*/
          //   description: AppStrings.configureAlarmMessage,
          child: Image.asset(
            AppIcons.settingInActive,
            key: itemKey,
          ),
        );
      },
    );
  }

  void showToolTip() {
    startShowCase([stettingSCKey]);
  }

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {
      AppPreferenceUtil().writeBool(PreferenceKeys.settingsMessageShown, true);
    }
  }
}

class StatsIcon extends StatefulWidget {
  StatsIcon(GlobalKey<StatsIconState> statsScreenKey)
      : super(key: statsScreenKey);

  @override
  State<StatefulWidget> createState() {
    return StatsIconState();
  }
}

class StatsIconState extends AppScreenState<StatsIcon> {
  GlobalKey statsSCKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    var temp = MediaQuery.of(context).size.width;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Container(
          width: MediaQuery.of(context).size.width,
          child: Center(
            child: Showcase.withWidget(
              animationDuration: Duration(milliseconds: 700),
              disableAnimation: true,
              key: statsSCKey,
              height: 100,
              width: constraints.maxWidth +
                  MediaQuery.of(context).size.width * 0.54,
              overlayColor: Colors.transparent,
              overlayOpacity: 0.0,
              container: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColor.showCaseBackgroundColor,
                          borderRadius: BorderRadius.all(Radius.circular(14.0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              spreadRadius: 4,
                              blurRadius: 10,
                              offset:
                                  Offset(0, 0), // changes position of shadow
                            ),
                          ]),
                      child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(
                            AppStrings.statsMessage,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: AppColor.showTextColor,
                                fontSize: 14.0,
                                fontFamily: "Circular",
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                    Transform.rotate(
                      angle: 90 * pi / 90,
                      child: Image.asset(
                        AppIcons.arrowDropUpBlack,
                        color: AppColor.showCaseBackgroundColor,
                        scale: 1.9,
                      ),
                    ),
                  ],
                ),
              ),
              /*shapeBorder: ,
                        showcaseBackgroundColor:,
                        descTextStyle: ,*/
              //   description: AppStrings.configureAlarmMessage,
              child: Image.asset(AppIcons.statsInActive),
            ),
          ),
        );
      },
    );
  }

  void showToolTip() {
    startShowCase([statsSCKey]);
  }

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {
      AppPreferenceUtil().writeBool(PreferenceKeys.statsMessageShown, true);
    }
  }
}

Widget getFadingEdgeParent(Widget child, BuildContext context) {
  return ShaderMask(
      shaderCallback: (rect) {
        return LinearGradient(
          begin: Alignment(0.0, -1.0),
          end: Alignment(0.0, -0.90),
          colors: [Colors.transparent, Colors.black],
        ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
      },
      blendMode: BlendMode.dstIn,
      child: ShaderMask(
          shaderCallback: (rect) {
            return LinearGradient(
              begin: Alignment(0.0, 1.0),
              end: Alignment(0.0, 0.9),
              colors: [Colors.transparent, Colors.black],
            ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
          },
          blendMode: BlendMode.dstIn,
          child: child));
}

LinearGradient getLinerGradient() {
  return LinearGradient(
      begin: Alignment.topCenter,
      // end: Alignment(0.0, -0.3055), //2 * (250/720) - 1
      end: Alignment(0.0, 1.6),
      stops: [
        0.0,
        // 0.5,
        0.4
      ],
      colors: [
        SettingProvider.activateColorfulTheme
            ? AppColor.appBackgroundGradientStartColor
            : AppColor.appBackgroundColor,
        AppColor.appBackgroundGradientEndColor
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
                    "Guardar",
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
