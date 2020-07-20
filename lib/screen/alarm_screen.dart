import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/alarm_modify_screen.dart';
import 'package:behend/screen/base/app_screen_state.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/app_strings.dart';
import 'package:behend/utils/custom_switch.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:behend/utils/show_case_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_reorderable_list/flutter_reorderable_list.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcase.dart';
import 'package:showcaseview/showcase_widget.dart';

class AlarmScreen extends StatefulWidget {
  final VoidCallback callback;

  AlarmScreen(this.callback, GlobalKey<AlarmScreenState> alarmScreenKey)
      : super(key: alarmScreenKey);

  @override
  AlarmScreenState createState() => AlarmScreenState();
}

class AlarmScreenState extends AppScreenState<AlarmScreen> {
  bool _show = true;
  double _currentOffset = 100;

  GlobalKey<AlarmRowWidgetState> alarmRowKey = GlobalKey();
  GlobalKey<AlarmScreenAppBarState> alarmAppBarKey = GlobalKey();
  GlobalKey removeAlarmSCKey = GlobalKey();

  List<AlarmEntity> alarms = [];

  AlarmProvider currentProvider;

  bool isReorderingInProcess = false;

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

  @override
  Widget build(BuildContext context) {
    //  updateScoreCard(hasAdd: true);
    return Consumer<AlarmProvider>(
      builder: (context, provider, child) {
        currentProvider = provider;
        if (provider.getsavedAlarms() != null && !isReorderingInProcess) {
          alarms.clear();
          alarms.addAll(provider.getsavedAlarms());
        }
        return Consumer<SettingProvider>(
          builder: (BuildContext context, SettingProvider value, Widget child) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Column(
//                alignment: Alignment.topCenter,
                children: <Widget>[
                  ShowCaseWidget(
                    builder: Builder(
                      builder: (context) =>
                          AlarmScreenAppBar(value: value, key: alarmAppBarKey),
                    ),
                    onFinish: showRemoveAlarmShowCase,
                  ),
                  Expanded(
                    child: getFadingEdgeParent(
                        ReorderableList(
                            onReorder: this._reorderCallback,
                            onReorderDone: this._reorderDone,
                            decoratePlaceholder: (Widget item, double opacity) {
                              return DecoratedPlaceholder(
                                  widget: item, offset: 0);
                            },
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(),
                              itemBuilder:
                                  (BuildContext context, int position) {
                                return GestureDetector(
                                  key: alarms[position].getKey(),
                                  onTap: () {
                                    provider.forEdit = true;
                                    pushAlarmViewScreen(context,
                                        alarmEntity: alarms[position]);
                                  },
                                  child: Dismissible(
                                      resizeDuration:
                                          Duration(milliseconds: 500),
                                      direction: DismissDirection.endToStart,
                                      key: UniqueKey(),
                                      confirmDismiss: (dir) {
                                        return showDialog<bool>(
                                            context: context,
                                            builder: (c) {
                                              return AlertDialog(
                                                title: Text("Delete Alarm"),
                                                content: Text("Do you really want to delete alarm"),
                                                actions: <Widget>[
                                                  FlatButton(
                                                    onPressed: () {
                                                      Navigator.of(context).pop(false);
                                                    },
                                                    child: Text("Cancel"),
                                                  ),
                                                  FlatButton(
                                                    onPressed: () {
                                                      Navigator.of(context).pop(true);
                                                    },
                                                    child: Text("Ok"),
                                                  )
                                                ],
                                              );
                                            });
                                      },
                                      onDismissed: (value) {
                                        provider.onDeleteAt(position, context);
                                      },
                                      child: ShowCaseWidget(
                                        builder: Builder(
                                          builder: (context) => AlarmRowWidget(
                                              data: alarms[position],
                                              isFirst: position == 0,
                                              isLast:
                                                  position == alarms.length - 1,
                                              context: context,
                                              provider: provider,
                                              position: position,
                                              globalKey: position == 1
                                                  ? alarmRowKey
                                                  : null,
                                              removeAlarmSCKey: position == 1
                                                  ? removeAlarmSCKey
                                                  : null),
                                        ),
                                        onFinish: () {
                                          AppPreferenceUtil().writeBool(
                                              PreferenceKeys.removeMessageShown,
                                              true);
                                          widget.callback();
                                        },
                                      )),
                                );
                              },
                              itemCount: alarms.length,
                            )),
                        context),
                  ),
                ],
              ),
              floatingActionButton: Padding(
                padding: EdgeInsets.only(bottom: 20.0),
                child: FloatingActionButton(
                  onPressed: () {
                    if (provider.getsavedAlarms().length == 30) {
                      showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text("Info"),
                              content: Text("30 Alarms limit has been reached"),
                              actions: <Widget>[
                                FlatButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text("Ok"),
                                ),
                              ],
                            );
                          });
                    } else {
                      pushAlarmViewScreen(context);
                    }

//                    // for testing
//                    AppPreferenceUtil()
//                        .writeBool(PreferenceKeys.helloMessageShown, false);
//                    AppPreferenceUtil()
//                        .writeBool(PreferenceKeys.removeMessageShown, false);
//                    AppPreferenceUtil()
//                        .writeBool(PreferenceKeys.statsMessageShown, false);
//                    AppPreferenceUtil()
//                        .writeBool(PreferenceKeys.settingsMessageShown, false);
//                    AppPreferenceUtil()
//                        .writeBool(PreferenceKeys.goodLuckMessageShown, false);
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

  // Returns index of item with given key
  int _indexOfKey(Key item) {
    return alarms.indexWhere((AlarmEntity d) => d.getKey() == item);
  }

  void _reorderDone(Key item) {
    final draggedItem = alarms[_indexOfKey(item)];
    debugPrint("Reordering finished for ${draggedItem.title}}");
    updateSortOrder(currentProvider);
    isReorderingInProcess = false;
    //  setState(() {});
  }

  bool _reorderCallback(Key item, Key newPosition) {
    int draggingIndex = _indexOfKey(item);
    int newPositionIndex = _indexOfKey(newPosition);

    // Uncomment to allow only even target reorder possition
    // if (newPositionIndex % 2 == 1)
    //   return false;

    final draggedItem = alarms[draggingIndex];
    setState(() {
      debugPrint("Reordering $item -> $newPosition");
      isReorderingInProcess = true;
      alarms.removeAt(draggingIndex);
      alarms.insert(newPositionIndex, draggedItem);
    });
    return true;
  }

  void pushAlarmViewScreen(context, {AlarmEntity alarmEntity}) {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => AlarmModifyScreen(
                currentAlarm: alarmEntity,
              )),
    );

    // for testing
    /*  Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MyHomePage()),
    );*/
  }

  void updateSortOrder(AlarmProvider provider) {
    for (int i = 0; i < alarms.length; i++) {
      alarms[i].sortOrder = i;
    }
    provider.updateAlarms(alarms);
  }

  void showConfigureShowCase() {
    //startShowCase([configureAlarmSCKey]);
    alarmAppBarKey.currentState.showToolTip();
  }

  void showRemoveAlarmShowCase() {
    alarmRowKey.currentState.showRemoveAlarmShowCase();
  }

  void showGoodLuckShowCase() {
    alarmAppBarKey.currentState.showGoodLuckShowCase();
  }
}

class AlarmScreenAppBar extends StatefulWidget {
  final SettingProvider value;

  AlarmScreenAppBar({
    GlobalKey<AlarmScreenAppBarState> key,
    this.value,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return AlarmScreenAppBarState();
  }
}

class AlarmScreenAppBarState extends AppScreenState<AlarmScreenAppBar> {
  GlobalKey configureAlarmSCKey = GlobalKey();
  var tipDefaultFontSize = 12.0;

  String tipDefaultString = AppStrings.configureAlarmMessage;

  var defaultToolAdjustValue = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Showcase.withWidget(
            animationDuration: Duration(milliseconds: 700),
            disableAnimation: true,
            key: configureAlarmSCKey,
            height: 100,
            width: constraints.maxWidth / 2 - defaultToolAdjustValue,
            overlayColor: Colors.transparent,
            overlayOpacity: 0.0,
            container: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  AppIcons.arrowDropUpBlack,
                  color: AppColor.showCaseBackgroundColor,
                  scale: 1.7,
                ),
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.showCaseBackgroundColor,
                    borderRadius: BorderRadius.all(Radius.circular(14.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.9),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(2, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Padding(
                      padding: EdgeInsets.only(
                          top: 28.0,
                          bottom: 28.0,
                          left: tipDefaultString ==
                                  AppStrings.configureAlarmMessage
                              ? 14.0
                              : 22.0,
                          right: tipDefaultString ==
                                  AppStrings.configureAlarmMessage
                              ? 14.0
                              : 22.0),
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
            child: getAppBarWidget(context, Image.asset(AppImages.logo)));
      },
    );
  }

  void showConfigureShowCase() {
    //startShowCase([configureAlarmSCKey]);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (!isShowCaseUnderProcess) {
        isShowCaseUnderProcess = true;
        ShowCaseUtils.showCaseAvailable(context, [configureAlarmSCKey])
            .then((value) {
          // return callback
        });
      }
    });
  }

  void showToolTip() {
    startShowCase([configureAlarmSCKey]);
  }

  @override
  void onShowcaseEnd(bool result) {
    if (result != null && result) {
      AppPreferenceUtil().writeBool(PreferenceKeys.helloMessageShown, true);
    }
  }

  void showGoodLuckShowCase() {
    if (!isShowCaseUnderProcess) {
      setState(() {
        tipDefaultFontSize = 20.0;
        defaultToolAdjustValue = 25;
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

class AlarmRowWidget extends StatefulWidget {
  AlarmRowWidget(
      {this.data,
      this.isFirst,
      this.isLast,
      this.context,
      this.provider,
      this.position,
      GlobalKey<AlarmRowWidgetState> globalKey,
      this.removeAlarmSCKey})
      : super(key: globalKey);

  final AlarmEntity data;
  final bool isFirst;
  final bool isLast;
  final BuildContext context;
  final AlarmProvider provider;
  final int position;
  final GlobalKey removeAlarmSCKey;

  @override
  State<StatefulWidget> createState() {
    return AlarmRowWidgetState();
  }
}

const activeThumb = [
  AppIcons.activeThumbImage1,
  AppIcons.activeThumbImage2,
  AppIcons.activeThumbImage3,
  AppIcons.activeThumbImage4
];

class AlarmRowWidgetState extends AppScreenState<AlarmRowWidget> {
  Widget _buildChild(BuildContext context, ReorderableItemState state) {
    BoxDecoration decoration;

    if (state == ReorderableItemState.dragProxy ||
        state == ReorderableItemState.dragProxyFinished) {
      // slightly transparent background white dragging (just like on iOS)
      decoration = BoxDecoration(color: Color(0xD0FFFFFF));
    } else {
      bool placeholder = state == ReorderableItemState.placeholder;
      decoration = BoxDecoration(
          /* border: Border(
              top: widget.isFirst && !placeholder
                  ? Divider.createBorderSide(context) //
                  : BorderSide.none,
              bottom: widget.isLast && placeholder
                  ? BorderSide.none //
                  : Divider.createBorderSide(context)),
          color: placeholder ? null : Colors.white*/
          );
    }

    Widget content = Opacity(
      opacity: state == ReorderableItemState.placeholder ? 0.0 : 1.0,
      child: getWidget(context, widget.provider, widget.position),
    );

    // For android dragging mode, wrap the entire content in DelayedReorderableListener
    content = DelayedReorderableListener(
      child: content,
    );

    return content;
  }

  Widget getWidget(BuildContext context, AlarmProvider provider, int position) {
    AlarmEntity entity = widget.data;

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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          (position == 1)
              ? LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    return Center(
                      child: widget.removeAlarmSCKey != null
                          ? (!AppPreferenceUtil()
                                  .readBool(PreferenceKeys.removeMessageShown)
                              ? Showcase.withWidget(
                                  animationDuration:
                                      Duration(milliseconds: 700),
                                  disableAnimation: true,
                                  key: widget.removeAlarmSCKey,
                                  height: 100,
                                  width: /*MediaQuery.of(context).size.width*/ constraints
                                      .maxWidth,
                                  overlayColor: Colors.transparent,
                                  overlayOpacity: 0.0,
                                  container: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(
                                            left: 8.0, top: 1.0),
                                        width: /* MediaQuery.of(context).size.width*/ constraints
                                                .maxWidth -
                                            8,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            color: AppColor
                                                .showCaseBackgroundColor,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(14.0))),
                                        child: Padding(
                                            padding: const EdgeInsets.only(
                                                top: 52.0,
                                                bottom: 52.0,
                                                left: 10,
                                                right: 10),
                                            child: Text(
                                              AppStrings.removeAlarmMessage,
                                              textAlign: TextAlign.center,
                                              style: AppFont.getCircular14Style(
                                                  color: AppColor.showTextColor,
                                                  isBold: true),
                                            )),
                                      ),
                                    ],
                                  ),
//                               shapeBorder: ,
//                          showcaseBackgroundColor:,
//                          descTextStyle: ,
                                  //   description: AppStrings.configureAlarmMessage,
                                  child: Center(child: Container()),
                                )
                              : Container())
                          : Container(),
                    );
                  },
                )
              : Container(),
          Container(
            decoration: BoxDecoration(),
            child: Card(
              elevation: 10.0, //entity.active ? 6.0 : 1.0,
              clipBehavior: Clip.hardEdge,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14.0))),
              child: Container(
                color:
                    !entity.active ? AppColor.appBackgroundColor : Colors.white,
                padding: EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16.0, right: 16.0, top: 18.0),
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
                                            MediaQuery.of(context).size.width *
                                                0.4,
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
                                                          !entity.active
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
                                                  style:
                                                      AppFont.getRoboto14Style(
                                                          color: AppColor
                                                              .appGreyColor),
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                          CustomSwitch(
                              key: ValueKey(entity.id),
                              activeColor: entity.gameColor,
                              color: entity.gameColor,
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableItem(
        key: widget.data.getKey(), //
        childBuilder: _buildChild);
  }

  void showRemoveAlarmShowCase() {
    if (!AppPreferenceUtil().readBool(PreferenceKeys.removeMessageShown)) {
      if (widget.removeAlarmSCKey != null) {
        if (!isShowCaseUnderProcess) {
          isShowCaseUnderProcess = true;
          ShowCaseUtils.showCaseAvailable(context, [widget.removeAlarmSCKey])
              .then((value) {
            isShowCaseUnderProcess = false;
            debugPrint("test 01");

            // return callback
          });
        }
      }
    }
  }
}
