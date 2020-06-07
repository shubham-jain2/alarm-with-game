import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class AlarmEndScreen extends StatelessWidget {
  Color gradientStart = Color.fromARGB(51, 0, 0, 0);
  Color gradientEnd = Colors.transparent;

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
                          "We need to eat",
                          style:
                              AppFont.getCircular18Style(color: Colors.white),
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Text(
                          "Ads help us develop and support app",
                          style: AppFont.getRoboto14Style(color: Colors.white),
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Image.asset(AppImages.ad),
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
                              "Close",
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
                          color: Colors.white.withOpacity(0.75),
                          child: Center(child: Text("AD SPACE")),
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
    //TODO for alarm change  comment line
    Navigator.pop(context);

   // SystemNavigator.pop(animated: true);
  }
}
