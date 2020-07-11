import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/copyright_screen.dart';
import 'package:behend/screen/privacy_policy_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingScreen extends StatelessWidget {
  final _supportEmail = "behendapp@gmail.com";

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingProvider>(
      builder: (context, model, child) {
        model.getappInfo();
        model.checkSystemDnd();
        model.checkOverlayPermission();
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20, top: 100),
                child: ListView(
                  padding: EdgeInsets.only(top: 40),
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
                        value: SettingProvider.isOverlay,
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
                        value: model.activateColorfulTheme,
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
                      subtitle: Text(_supportEmail,
                          style: AppFont.getRoboto14Style(
                              color: AppColor.appGreyColor)),
                      onTap: () async {
                        final url = "mailto:$_supportEmail";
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
                    )
                  ],
                ),
              ),
              getAppBarWidget(context, model, Image.asset(AppImages.logo),
                  forSetting: true)
            ],
          ),
        );
      },
    );
  }
}
