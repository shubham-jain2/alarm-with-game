import 'dart:math';

import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/alarm_modify_screen.dart';
import 'package:behend/screen/base/app_screen_state.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_strings.dart';
import 'package:behend/utils/common_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcase.dart';

class AlarmScreen extends StatefulWidget {
  @override
  _AlarmScreenState createState() => _AlarmScreenState();
}

class _AlarmScreenState extends AppScreenState<AlarmScreen> with TickerProviderStateMixin{
  ScrollController _scrollController = ScrollController();
  bool _show = true;
  double _currentOffset = 100;
  GlobalKey configureAlarmSCKey = GlobalKey();
  GlobalKey _removeAlarmSCKey = GlobalKey();
  List<AlarmEntity> alarms = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1), (){
        startShowCase([configureAlarmSCKey]);
      });
    });
    super.initState();
    //handleScroll();
  }

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {}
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
    return Consumer<AlarmProvider>(
      builder: (context, provider, child) {
        alarms.clear();
        if (provider.getsavedAlarms() != null){
          alarms.addAll(provider.getsavedAlarms());
        }
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PreferredSize(
              preferredSize: Size.fromHeight(max(20, _currentOffset)),
              child: SafeArea(
                child: Showcase.withWidget(
                  key: configureAlarmSCKey,
                  height: 200.0,
                  width: MediaQuery.of(context).size.width,
                  overlayColor: null,
                  container: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(0.0),
                        height: 35,
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_drop_up,
                            color: AppColor.showCaseBackgroundColor,
                            size: 50,
                          ), onPressed: () {  },
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color:  AppColor.showCaseBackgroundColor,
                            borderRadius: BorderRadius.all(Radius.circular(10.0))
                        ),
                        child: Padding(
                            padding: const EdgeInsets.only(
                                top: 28.0, bottom: 28.0, left: 14.0, right: 14.0),
                            child: Text(AppStrings.configureAlarmMessage, textAlign: TextAlign.center, style: TextStyle(color: AppColor.showTextColor, fontSize: 12.0, fontFamily: "Circular"),)),
                      ),
                    ],
                  ),
                 /* shapeBorder: ,
                  showcaseBackgroundColor:,
                  descTextStyle: ,
                  description: AppStrings.configureAlarmMessage,*/
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4.0, vertical: 2.0),
                      child: Image.asset(AppImages.logo)),
                ),
              )),
          body: ReorderableListView(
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
                for (int position = 0; position < alarms.length; position++)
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
                        child: position == 1
                            ? Showcase(
                                key: _removeAlarmSCKey,
                                description: AppStrings.removeAlarmMessage,
                                child: getWidget(context, provider, position),
                              )
                            : getWidget(context, provider, position)),
                  )
              ]),
          floatingActionButton: Padding(
            padding: EdgeInsets.only(bottom: 30.0),
            child: FloatingActionButton(
              onPressed: () {
                pushAlarmViewScreen(context);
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
      child: Card(
        elevation: entity.active ? 4.0 : 1.0,
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14.0))),
        child: Container(
          color: !entity.active ? AppColor.appBackgroundColor : Colors.white,
          padding: EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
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
                                                .withOpacity(
                                                    !entity.active ? 0.5 : 1)),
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
                      onChanged: (value){
                      //  alarms[position].active = value;
                        provider.setAlarmActivation(position, value);
                      }
                    )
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
                                      ? AppColor.appBlackColor.withOpacity(0.5)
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
    );
  }

  void updateSortOrder(AlarmProvider provider) {
    for(int i = 0; i < alarms.length; i++){
      alarms[i].sortOrder = i;
    }
    provider.updateAlarms(alarms);
  }
}
