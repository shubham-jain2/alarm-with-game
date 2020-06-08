import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/alarm_appear_screen.dart';
import 'package:behend/screen/alarm_modify_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:provider/provider.dart';

class AlarmScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AlarmProvider>(
      builder: (context, provider, child) {
        return Container(
          height: double.maxFinite,
          child: Stack(
            alignment: AlignmentDirectional.bottomCenter,
            children: <Widget>[
              ListView.builder(
                itemCount: provider.getsavedAlarms() == null
                    ? 0
                    : provider.getsavedAlarms().length,
                itemBuilder: (context, position) {
                  return GestureDetector(
                    onTap: () {
                      provider.currentAlarm =
                          provider.getsavedAlarms()[position];
                      provider.forEdit = true;
                      pushAlarmViewScreen(context);
                    },
                    child: Dismissible(
                        direction: DismissDirection.endToStart,
                        key: ObjectKey(provider.getsavedAlarms()[position]),
                        onDismissed: (value) {
                          if (value == DismissDirection.endToStart) {
                            provider.onDeleteAt(position, context);
                          }
                        },
                        child: getWidget(context, provider, position)),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  //TODO Remove first to child and row for alarm
                  Padding(
                    padding: EdgeInsets.only(bottom: 30.0),
                    child: FloatingActionButton(
                      heroTag: null,
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => AlarmAppearScreen(1)),
                      ),
                      backgroundColor: AppColor.appRedColor,
                      child: Icon(Icons.alarm),
                    ),
                  ),
                  SizedBox(width: 40.0),
                  Padding(
                    padding: EdgeInsets.only(bottom: 30.0),
                    child: FloatingActionButton(
                      heroTag: null,
                      onPressed: () {
                        provider.currentAlarm = AlarmEntity();
                        pushAlarmViewScreen(context);
                      },
                      backgroundColor: AppColor.appYellowColor,
                      child: Icon(Icons.add),
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void pushAlarmViewScreen(context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AlarmModifyScreen()),
    );
  }

  Widget getWidget(BuildContext context, AlarmProvider provider, int position) {
    AlarmEntity entity = provider.getsavedAlarms()[position];
    return Container(
      margin: EdgeInsets.only(bottom: 8.0),
      padding: EdgeInsets.only(left: 20, right: 20.0),
      child: Card(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14.0))),
        child: Container(
          foregroundDecoration: entity.active
              ? BoxDecoration()
              : BoxDecoration(
                  color: Colors.white,
                  backgroundBlendMode: BlendMode.saturation,
                ),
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
                                  child: entity.game != null ? Image.asset(
                                    entity.game.icon,
                                    color: Colors.white,
                                  ) : Container(),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.rectangle,
                                      color: entity.game != null ? entity.game.color : AppColor.primaryColor,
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
                                        style: AppFont.getCircular26Style(),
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
                      activeColor: entity.game != null ? entity.game.color: Colors.white,
                      trackColor: AppColor.appBackgroundColor,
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
                    color: entity.game.shadeColor,
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    shape: BoxShape.rectangle),
                child: Row(
                  children: entity.repeatDays
                      .map((e) => Padding(
                            padding: EdgeInsets.only(left: 10.0),
                            child: Text(
                              provider.weekDays[e],
                              style: AppFont.getRoboto12Style(
                                  color: entity.game.color),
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
