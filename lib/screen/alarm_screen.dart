import 'dart:math';

import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/alarm_appear_screen.dart';
import 'package:behend/screen/alarm_modify_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

class AlarmScreen extends StatefulWidget {
  @override
  _AlarmScreenState createState() => _AlarmScreenState();
}

class _AlarmScreenState extends State<AlarmScreen> {
  ScrollController _scrollController = ScrollController();
  bool _show = true;
  double _currentOffset = 100;

  @override
  void initState() {
    super.initState();
    //handleScroll();
  }

  void handleScroll() async {
    _scrollController.addListener(() {
      print(_scrollController.offset);
      setState(() {
        if (_scrollController.offset < 100){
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
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(max(20, _currentOffset)),
            child: SafeArea(
                child: Image.asset(AppImages.logo)),
          ),
          body: NotificationListener(
            onNotification: (notification) {
              setState(() {
                if (notification is ScrollStartNotification) {
                  _show = false;
                }
                if (notification is ScrollEndNotification) {
                  _show = true;
                }
              });
            },
            child: ListView.builder(
              shrinkWrap: true,
              controller: _scrollController,
              itemCount: provider.getsavedAlarms() == null
                  ? 0
                  : provider.getsavedAlarms().length,
              itemBuilder: (context, position) {
                return GestureDetector(
                  onTap: () {
                    provider.forEdit = true;
                    pushAlarmViewScreen(context,
                        alarmEntity: provider.getsavedAlarms()[position]);
                  },
                  child: Dismissible(
                      direction: DismissDirection.endToStart,
                      key: UniqueKey(),
                      onDismissed: (value) {
                        if (value == DismissDirection.endToStart) {
                          provider.onDeleteAt(position, context);
                        }
                      },
                      child: getWidget(context, provider, position)),
                );
              },
            ),
          ),
          floatingActionButton: Padding(
            padding: EdgeInsets.only(bottom: 30.0),
            child: AnimatedOpacity(
              opacity: _show ? 1.0 : 0.4,
              duration: Duration(milliseconds: 100),
              child: FloatingActionButton(
                onPressed: () {
                  pushAlarmViewScreen(context);
                },
                backgroundColor: AppColor.appYellowColor,
                child: Icon(Icons.add),
              ),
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
    AlarmEntity entity = provider.getsavedAlarms()[position];
    return Container(
      margin: EdgeInsets.only(bottom: 8.0),
      padding: EdgeInsets.only(left: 20, right: 20.0),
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
                      onChanged: (value) =>
                          provider.setAlarmActivation(position, value),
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
}
