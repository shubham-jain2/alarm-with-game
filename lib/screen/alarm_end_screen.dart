import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/screen/alarm_appear_screen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
//import 'package:firebase_admob/firebase_admob.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class AlarmEndScreen extends StatefulWidget {
//  static const String testDevice = 'TEST_EMULATOR';
//  static const MobileAdTargetingInfo targetingInfo = MobileAdTargetingInfo(
//    testDevices: testDevice != null ? <String>[testDevice] : null,
//    keywords: <String>['demoapp', 'nice apps'],
//    contentUrl: "http:///www.google.com",
//    childDirected: true,
//    nonPersonalizedAds: true,
//  );
  final int currentAlarmId;

  const AlarmEndScreen({this.currentAlarmId, Key key}) : super(key: key);

  @override
  _AlarmEndScreenState createState() => _AlarmEndScreenState();
}

class _AlarmEndScreenState extends State<AlarmEndScreen> {
  static Future closeClicked(id) async =>
      await AlarmShowChannel.invokeMethod("closeClicked", <dynamic>[id]);
  static Future onDisplay(id) async =>
      await AlarmShowChannel.invokeMethod("alarmEnd", <dynamic>[id]);
  Color gradientStart = Color.fromARGB(51, 0, 0, 0);

  Color gradientEnd = Colors.transparent;
//TODO enable ads
//  BannerAd myBanner;
//  BannerAd bigbanner;

//  BannerAd buildBannerAd() {
//    return BannerAd(
//        adUnitId: BannerAd.testAdUnitId,
//        size: AdSize.banner,
//        listener: (MobileAdEvent event) {
//          if (event == MobileAdEvent.loaded) {
//            myBanner..show();
//          }
//        });
//  }
//
//  BannerAd buildLargeBannerAd() {
//    return BannerAd(
//        adUnitId: BannerAd.testAdUnitId,
//        size: AdSize.mediumRectangle,
//        listener: (MobileAdEvent event) {
//          if (event == MobileAdEvent.loaded) {
//            bigbanner
//              ..show(
//                  anchorType: AnchorType.top,
//                  anchorOffset: MediaQuery.of(context).size.height * 0.35);
//          }
//        });
//  }

  @override
  void initState() {
    super.initState();
    onDisplay(widget.currentAlarmId ?? 0);
//    myBanner = buildBannerAd()..load();
//    bigbanner = buildLargeBannerAd()..load();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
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
            child: Consumer<AlarmManager>(
              builder:
                  (BuildContext context, AlarmManager value, Widget child) {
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
                        Text(
                          "Necesitamos comer...",
                          style:
                              AppFont.getCircular18Style(color: Colors.white),
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Text(
                          "Los anuncios nos ayudan a desarrollar y respaldar \n la aplicación",
                          style: AppFont.getRoboto14Style(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Container(
                          height: 300,
                          width: 300,
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        SizedBox(
                          height: 50,
                          width: 150,
                          child: FlatButton(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14.0)),
                            color: Colors.white,
                            child: Text(
                              "Cerrar",
                              style: AppFont.getCircular16Style(),
                            ),
                            onPressed: () => _continue(context: context),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                          height: 60,
                          width: double.maxFinite,
                          // color: Colors.white.withOpacity(0.75),
                          child: Container(),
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
    );
  }

  void _continue({BuildContext context}) {
    closeClicked(widget.currentAlarmId ?? 0);
//    SystemNavigator.pop(animated: true);
  }
  @override
  void dispose() {
    super.dispose();
//    myBanner?.dispose();
//    myBanner = null;
//    bigbanner?.dispose();
//    bigbanner = null;
  }
}
