import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/copyright_screen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/screen/privacy_policy_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_statusbarcolor/flutter_statusbarcolor.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

const SupportEmail = "behendapp@gmail.com";

class SettingScreen extends StatefulWidget {
  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  void dispose() {
    super.dispose();
    SystemChannels.lifecycle.setMessageHandler(null);
  }

  @override
  void initState() {
    super.initState();
    SystemChannels.lifecycle.setMessageHandler((msg) {
      debugPrint('SystemChannels> $msg');
      if (msg == AppLifecycleState.resumed.toString()) {
        FlutterStatusbarcolor.setStatusBarWhiteForeground(false);
        Provider.of<SettingProvider>(context, listen: false).checkPermissions();
      }
      return Future.value("Ok");
    });
    Provider.of<SettingProvider>(context, listen: false).checkPermissions();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingProvider>(
      builder: (context, model, child) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: <Widget>[
              getAppBarWidget(context, Image.asset(AppImages.logo)),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                  child: getFadingEdgeParent(
                      ListView(
                        padding: EdgeInsets.all(0.0),
                        shrinkWrap: true,
                        children: <Widget>[
                          ListTile(
                            title: Text(
                              "Alarmas",
                              style: AppFont.getCircular18Style(),
                            ),
                            subtitle: Text(
                              "Permitir alarmas en modo no molestar",
                              style: AppFont.getRoboto14Style(
                                  color: AppColor.appGreyColor),
                            ),
                            trailing: Checkbox(
                              activeColor: AppColor.primaryColor,
                              value: model.isDndOn,
                              onChanged: model.setDnd,
                            ),
                          ),
                          ListTile(
                            //title: Text("Overlay", style: AppFont.getCircular18Style(),),
                            title: Text("Mostrar Encima de Otras Apps",
                                style: AppFont.getCircular18Style()),
                            trailing: Checkbox(
                              activeColor: AppColor.primaryColor,
                              value: model.isOverlayEnabled,
                              onChanged: model.setOverlay,
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Racha de Fin de Semana",
                              style: AppFont.getCircular18Style(),
                            ),
                            trailing: Checkbox(
                              activeColor: AppColor.primaryColor,
                              focusColor: AppColor.appGreyColor,
                              value: model.weekendStreakActivated,
                              onChanged: model.setweekendStreakActivated,
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Tema Colorido",
                              style: AppFont.getCircular18Style(),
                            ),
                            trailing: Checkbox(
                              activeColor: AppColor.primaryColor,
                              value: SettingProvider.activateColorfulTheme,
                              onChanged: model.activeColorfulTheme,
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Política de Privacidad",
                              style: AppFont.getCircular18Style(),
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PrivacyPolicyScreen()),
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Licencia de Copyright",
                              style: AppFont.getCircular18Style(),
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => CopyrightScreen()),
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Contactanos",
                              style: AppFont.getCircular18Style(),
                            ),
                            subtitle: Text(SupportEmail,
                                style: AppFont.getRoboto14Style(
                                    color: AppColor.appGreyColor)),
                            onTap: () async {
                              final url = "mailto:$SupportEmail";
                              if (await canLaunch(url) == null) {
                                throw 'Could not launch $url';
                              } else {
                                await launch(url);
                              }
                            },
                          ),
                          ListTile(
                            title: Text(
                              model.appName,
                              style: AppFont.getCircular18Style(),
                            ),
                            subtitle: Text("Version" + model.version,
                                style: AppFont.getRoboto14Style(
                                    color: AppColor.appGreyColor)),
                          ),
                        ],
                      ),
                      context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
