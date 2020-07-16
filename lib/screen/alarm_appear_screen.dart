import 'dart:math';

import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/screen/games/known_color.dart';
import 'package:behend/screen/games/search_path_screen.dart';
import 'package:behend/screen/games/smiles_for_miles.dart';
import 'package:behend/screen/stats_screen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
//import 'package:firebase_admob/firebase_admob.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

const AlarmShowChannel = PlatformChannel;//MethodChannel("com.crinoid.behend.alarmappear");

class AlarmAppearScreen extends StatefulWidget {
  final int _currentAlarmId;

  AlarmAppearScreen(this._currentAlarmId) {
    print("got alarm id in alarm appear $_currentAlarmId");
  }

  @override
  _AlarmAppearScreenState createState() => _AlarmAppearScreenState();
}

class _AlarmAppearScreenState extends State<AlarmAppearScreen> {
  static Future cancelClicked(id) async =>
      await AlarmShowChannel.invokeMethod("cancelClicked", <dynamic>[id]);

  static Future continueClicked(id) async =>
      await AlarmShowChannel.invokeMethod("continueClicked", <dynamic>[id]);

//  static const String testDevice = 'TEST_EMULATOR';
//  static const MobileAdTargetingInfo targetingInfo = MobileAdTargetingInfo(
//    testDevices: testDevice != null ? <String>[testDevice] : null,
//    keywords: <String>['demoapp', 'nice apps'],
//    contentUrl: "http:///www.google.com",
//    childDirected: true,
//    nonPersonalizedAds: true,
//  );
//TODO enable ads

//  BannerAd myBanner;
//
//  BannerAd buildBannerAd() {
//    return BannerAd(
//        adUnitId: BannerAd.testAdUnitId,
//        size: AdSize.banner,
//        listener: (MobileAdEvent event) {
//          if (event == MobileAdEvent.loaded) {
//            myBanner
//              ..show(
//                  anchorOffset: 0.0,
//                  anchorType: AnchorType.bottom,
//                  horizontalCenterOffset: 0.0);
//          }
//        });
//  }

//  BannerAd buildLargeBannerAd() {
//    return BannerAd(
//        adUnitId: BannerAd.testAdUnitId,
//        size: AdSize.largeBanner,
//        listener: (MobileAdEvent event) {
//          if (event == MobileAdEvent.loaded) {
//            myBanner
//              ..show(
//                  anchorType: AnchorType.top,
//                  anchorOffset: MediaQuery.of(context).size.height * 0.15);
//          }
//        });
//  }

  @override
  void initState() {
    super.initState();
//    myBanner = buildBannerAd()..load();
  }

  @override
  void dispose() {
//    myBanner.dispose();
    super.dispose();
  }


  final weekDays = [
    "Lunes",
    "Martes",
    "Miércoles",
    "Jueves",
    "Viernes",
    "Sábado",
    "Domingo"
  ];
  Color gradientStart = Color.fromARGB(51, 0, 0, 0);
  Color gradientEnd = Colors.transparent;

  final backbrounds = [
    AppImages.background1,
    AppImages.background2,
    AppImages.background3,
    AppImages.background4,
    AppImages.background5,
    AppImages.background6,
    AppImages.background7,
    AppImages.background8,
    AppImages.background9,
    AppImages.background10,
    AppImages.background11,
    AppImages.background12,
  ];


  @override
  Widget build(BuildContext context) {
    AppPreferenceUtil().writeString(
        PreferenceKeys.alarmBackground, backbrounds[Random().nextInt(12)]);
    print(backbrounds[Random().nextInt(12)]);

    return WillPopScope(
      onWillPop: () {
        return Future.value(false);
      },
      child: Material(
        child: Stack(
          children: <Widget>[
            ShaderMask(
              shaderCallback: (rect) {
                return LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [gradientStart, gradientEnd],
                ).createShader(
                    Rect.fromLTRB(0, -140, rect.width, rect.height - 20));
              },
              blendMode: BlendMode.darken,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppPreferenceUtil()
                        .readString(PreferenceKeys.alarmBackground)),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Container(
              child: Consumer<AlarmProvider>(
                builder:
                    (BuildContext context, AlarmProvider value, Widget child) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      SafeArea(
                          child: Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: Image.asset(AppImages.logo),
                      )),
                      Column(
                        children: <Widget>[
                          Image.asset(AppIcons.allarmIconBig),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
//                            value.getAlarmById(widget._currentAlarmId)?.time ??
//                                "not got"
                            new DateFormat.jm().format(new DateTime.now()),
                            style:
                                AppFont.getCircular48Style(color: Colors.white),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
                            "${weekDays[DateTime.now().weekday - 1]} · ${allMonths[DateTime.now().month - 1]}  ${DateTime.now().day}",
                            style:
                                AppFont.getCircular18Style(color: Colors.white),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
                            "${value.getAlarmById(this.widget._currentAlarmId)?.title ?? ""}",
                            style:
                                AppFont.getCircular18Style(color: Colors.white),
                          )
                        ],
                      ),
                      Column(
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              if (!(value
                                      .getAlarmById(widget._currentAlarmId)
                                      ?.isReminder ??
                                  true))
                                SizedBox(
                                  height: 50,
                                  width: 150,
                                  child: OutlineButton(
                                    borderSide: BorderSide(color: Colors.white),
                                    color: Colors.white,
                                    child: Text(
                                      "Cancelar",
                                      style: AppFont.getCircular16Style(
                                          color: Colors.white),
                                    ),
                                    splashColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            new BorderRadius.circular(14.0)),
                                    onPressed: () {
                                      _cancelAction();
                                    },
                                  ),
                                ),
                              SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                height: 50,
                                width: 150,
                                child: FlatButton(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(14.0)),
                                  color: Colors.white,
                                  child: Text(
                                    "Continuar",
                                    style: AppFont.getCircular16Style(),
                                  ),
                                  onPressed: () => _continue(value),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 80,
                          ),
                        ],
                      )
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _cancelAction() {
    cancelClicked(widget._currentAlarmId);
    updateScoreCard(hasAdd: false);
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (BuildContext context) {
      return AlarmEndScreen(currentAlarmId: widget._currentAlarmId,);
    }));
//    Navigator.pop(context);
  }

  void _continue(AlarmProvider provider) {
    continueClicked(widget._currentAlarmId);
    final games = [
      SearchPathScreen(),
      EasySortScreen(),
      SmilesForMiles(),
      KnownColorScreen()
    ];
    updateScoreCard(hasAdd: true);
    AlarmEntity entity = provider.getAlarmById(widget._currentAlarmId);
    if (entity == null || widget._currentAlarmId == null) {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (BuildContext context) {
        return games[Random().nextInt(4)];
      }));
    }

    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (BuildContext context) {
      if (entity.isReminder) {
        return AlarmEndScreen(
          currentAlarmId: widget._currentAlarmId,
        );
      }
      if (entity.gameType != 4) {
        return games[entity.gameType];
      }

      return games[Random().nextInt(4)];
    }));

  }
}
