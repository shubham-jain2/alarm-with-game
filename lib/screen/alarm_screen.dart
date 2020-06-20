import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/alarm_modify_screen.dart';
import 'package:behend/screen/base/app_screen_state.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/app_strings.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:behend/utils/show_case_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcase.dart';

class AlarmScreen extends StatefulWidget {
  final VoidCallback callback;

  AlarmScreen(this.callback, GlobalKey<AlarmScreenState> alarmScreenKey)
      : super(key: alarmScreenKey);

  @override
  AlarmScreenState createState() => AlarmScreenState();
}

class AlarmScreenState extends AppScreenState<AlarmScreen> {
  ScrollController _scrollController = ScrollController();
  bool _show = true;
  double _currentOffset = 100;
  GlobalKey configureAlarmSCKey = GlobalKey();
  GlobalKey _removeAlarmSCKey = GlobalKey();
  List<AlarmEntity> alarms = [];

  var tipDefaultFontSize = 12.0;

  String tipDefaultString = AppStrings.configureAlarmMessage;

  var defaultToolAdjustValue = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 2), () {
        if (!AppPreferenceUtil().readBool(PreferenceKeys.helloMessageShown)) {
          showConfigureShowCase();
        } else if (!AppPreferenceUtil()
            .readBool(PreferenceKeys.removeMessageShown)) {
          showRemoveAlarmShowCase();
        } else {
          widget.callback();
        }
      });
    });
    //handleScroll();
  }

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {}
  }

  void showRemoveAlarmToolTip() {
    showRemoveAlarmShowCase();
  }

  void handleScroll() async {
    _scrollController.addListener(() {
      print(_scrollController.offset);
      setState(() {
        if (_scrollController.offset < 100) {
          _currentOffset = 100 - _scrollController.offset;
        }

//        if (_scrollController.position.userScrollDirection ==
//            ScrollDirection.idle) {
//          _show = true;
//        } else {
//          _show = false;
//        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    //  updateScoreCard(hasAdd: true);
    return Consumer<AlarmProvider>(
      builder: (context, provider, child) {
        alarms.clear();
        if (provider.getsavedAlarms() != null) {
          alarms.addAll(provider.getsavedAlarms());
        }
        return Consumer<SettingProvider>(
          builder: (BuildContext context, SettingProvider value, Widget child) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Stack(
                alignment: Alignment.topCenter,
                children: <Widget>[
                  ReorderableListView(
                      padding: EdgeInsets.only(top: 120.0),
                      onReorder: (int start, int current) {
                        // dragging from top to bottom
                        if (start < current) {
                          int end = current - 1;
                          AlarmEntity startItem = alarms[start];
                          int i = 0;
                          int local = start;
                          do {
                            alarms[local] = alarms[++local];
                            i++;
                          } while (i < end - start);
                          alarms[end] = startItem;
                        }
                        // dragging from bottom to top
                        else if (start > current) {
                          AlarmEntity startItem = alarms[start];
                          for (int i = start; i > current; i--) {
                            alarms[i] = alarms[i - 1];
                          }
                          alarms[current] = startItem;
                        }
                        updateSortOrder(provider);
                        setState(() {});
                      },
                      children: [
                        for (int position = 0;
                        position < alarms.length;
                        position++)
                          GestureDetector(
                            key: ValueKey(alarms[position].title),
                            onTap: () {
                              provider.forEdit = true;
                              pushAlarmViewScreen(context,
                                  alarmEntity: alarms[position]);
                            },
                            child: Dismissible(
                                direction: DismissDirection.endToStart,
                                key: UniqueKey(),
                                onDismissed: (value) {
                                  provider.onDeleteAt(position, context);
                                },
                                child:
                                getWidget(context, provider, position)),
                          )
                      ]),
                  Showcase.withWidget(
                    animationDuration: Duration(milliseconds: 700),
                    key: configureAlarmSCKey,
                    height: 100,
                    width: MediaQuery.of(context).size.width / 2 -
                        defaultToolAdjustValue,
                    overlayColor: null,
                    container: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(),
                          child: Image.asset(
                            AppIcons.arrowDropUpBlack,
                            color: AppColor.showCaseBackgroundColor,
                            scale: 1.7,
                          ),
                        ),
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColor.showCaseBackgroundColor,
                              borderRadius:
                              BorderRadius.all(Radius.circular(10.0))),
                          child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 28.0,
                                  bottom: 28.0,
                                  left: 14.0,
                                  right: 14.0),
                              child: Text(
                                tipDefaultString,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: AppColor.showTextColor,
                                    fontSize: tipDefaultFontSize,
                                    fontFamily: "Circular",
                                    fontWeight: FontWeight.bold),
                              )),
                        ),
                      ],
                    ),
                    /*shapeBorder: ,
                    showcaseBackgroundColor:,
                    descTextStyle: ,*/
                    //   description: AppStrings.configureAlarmMessage,
                    child: getAppBar(context, value),
                  ),
                ],
              ),
              floatingActionButton: Padding(
                padding: EdgeInsets.only(bottom: 30.0),
                child: FloatingActionButton(
                  onPressed: () {
                    pushAlarmViewScreen(context);

                    // for testing
                    AppPreferenceUtil()
                        .writeBool(PreferenceKeys.helloMessageShown, false);
                    AppPreferenceUtil()
                        .writeBool(PreferenceKeys.removeMessageShown, false);
                    AppPreferenceUtil()
                        .writeBool(PreferenceKeys.statsMessageShown, false);
                    AppPreferenceUtil()
                        .writeBool(PreferenceKeys.settingsMessageShown, false);
                    AppPreferenceUtil()
                        .writeBool(PreferenceKeys.goodLuckMessageShown, false);
                  },
                  backgroundColor: AppColor.appYellowColor,
                  child: Icon(Icons.add),
                ),
              ),
              floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
            );
          },

        );
      },
    );
  }

  void pushAlarmViewScreen(context, {AlarmEntity alarmEntity}) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => AlarmModifyScreen(
                currentAlarm: alarmEntity,
              )),
    );
  }

  Widget getWidget(BuildContext context, AlarmProvider provider, int position) {
    AlarmEntity entity = alarms[position];
    return Container(
      margin: EdgeInsets.only(bottom: 8.0),
      padding: EdgeInsets.only(left: 20, right: 20.0),
      /*  decoration: BoxDecoration(
        boxShadow: [
          new BoxShadow(
            color: Colors.black,
            blurRadius: 2.0
          )
        ]
      ),*/
      child: Container(
        decoration: BoxDecoration(
//          boxShadow: [
//             BoxShadow(
//              color: AppColor.switchTrackColor,
//              blurRadius: 10.0,
//            ),
//          ],
            ),
        child: Card(
          elevation: 10.0, //entity.active ? 6.0 : 1.0,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(14.0))),
          child: Container(
            color: !entity.active ? AppColor.appBackgroundColor : Colors.white,
            padding: EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                position == 0
                    ? Showcase.withWidget(
                        animationDuration: Duration(milliseconds: 700),
                        disableAnimation: true,
                        key: _removeAlarmSCKey,
                        height: 100,
                        width: MediaQuery.of(context).size.width,
                        overlayColor: null,
                        container: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              margin: EdgeInsets.only(left: 8.0, top: 24.0),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: AppColor.showCaseBackgroundColor,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0))),
                              child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 51.0,
                                      bottom: 51.0,
                                      left: 26.5,
                                      right: 26.5),
                                  child: Text(
                                    AppStrings.removeAlarmMessage,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: AppColor.showTextColor,
                                        fontSize: 14.0,
                                        fontFamily: "Circular",
                                        fontWeight: FontWeight.bold),
                                  )),
                            ),
                          ],
                        ),
                        /*shapeBorder: ,
                      showcaseBackgroundColor:,
                      descTextStyle: ,*/
                        //   description: AppStrings.configureAlarmMessage,
                        child: Container(),
                      )
                    : Container(),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 16.0, right: 16.0, top: 18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  Container(
                                    height: 50,
                                    width: 50,
                                    child: Image.asset(
                                      entity.gameIcon,
                                      color: !entity.active
                                          ? AppColor.appDarkDisableColor
                                          : Colors.white,
                                    ),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        color: !entity.active
                                            ? AppColor.appDisableColor
                                            : entity.gameColor,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(14.0))),
                                  ),
                                  SizedBox(
                                    width: 16.0,
                                  ),
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          entity.time,
                                          style: AppFont.getCircular26Style(
                                              color: AppColor.appBlackColor
                                                  .withOpacity(!entity.active
                                                      ? 0.5
                                                      : 1)),
                                        ),
                                        Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.45,
                                            child: Text(
                                              entity.title,
                                              style: AppFont.getRoboto14Style(
                                                  color: AppColor.appGreyColor),
                                              overflow: TextOverflow.ellipsis,
                                            ))
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      CupertinoSwitch(
                          activeColor: entity.gameColor,
                          trackColor: AppColor.switchTrackColor,
                          value: entity.active,
                          onChanged: (value) {
                            //  alarms[position].active = value;
                            provider.setAlarmActivation(position, value);
                          })
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 10.0, right: 10.0),
                  decoration: BoxDecoration(
                      color: !entity.active
                          ? AppColor.appDisableColor
                          : entity.shadeColor,
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      shape: BoxShape.rectangle),
                  child: Row(
                    children: entity.repeatDays
                        .map((e) => Padding(
                              padding: EdgeInsets.only(left: 10.0),
                              child: Text(
                                weekDays[e],
                                style: AppFont.getRoboto12Style(
                                    color: !entity.active
                                        ? AppColor.appBlackColor
                                            .withOpacity(0.5)
                                        : entity.gameColor),
                              ),
                            ))
                        .toList(),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateSortOrder(AlarmProvider provider) {
    for (int i = 0; i < alarms.length; i++) {
      alarms[i].sortOrder = i;
    }
    provider.updateAlarms(alarms);
  }

  void showConfigureShowCase() {
    //startShowCase([configureAlarmSCKey]);
    if (!isShowCaseUnderProcess) {
      isShowCaseUnderProcess = true;
      ShowCaseUtils.showCaseAvailable(
          context, [configureAlarmSCKey, _removeAlarmSCKey]).then((value) {
        isShowCaseUnderProcess = false;
        AppPreferenceUtil().writeBool(PreferenceKeys.helloMessageShown, true);
        // return callback
      });
    }
  }

  void showRemoveAlarmShowCase() {
    if (!isShowCaseUnderProcess) {
      isShowCaseUnderProcess = true;
      ShowCaseUtils.showCaseAvailable(context, [_removeAlarmSCKey])
          .then((value) {
        isShowCaseUnderProcess = false;
        AppPreferenceUtil().writeBool(PreferenceKeys.removeMessageShown, true);

        // return callback
      });
    }
  }

  void showGoodLuckShowCase() {
    if (!isShowCaseUnderProcess) {
      setState(() {
        tipDefaultFontSize = 20.0;
        defaultToolAdjustValue = 45;
        isShowCaseUnderProcess = true;
        tipDefaultString = AppStrings.goodLuckMessage;
      });
      ShowCaseUtils.showCaseAvailable(context, [configureAlarmSCKey])
          .then((value) {
        isShowCaseUnderProcess = false;
        AppPreferenceUtil()
            .writeBool(PreferenceKeys.goodLuckMessageShown, true);

        // return callback
      });
    }
  }
}
