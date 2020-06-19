import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/copyright_screen.dart';
import 'package:behend/screen/privacy_policy_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingScreen extends StatelessWidget {
  final _supportEmail = "behendapp@gmail.com";

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingProvider>(
      builder: (context, model, child) {
        model.getappInfo();
        model.checkSystemDnd(resetPreference: true);
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(100),
            child: Image.asset(AppImages.logo),
          ),
          body: Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: ListView(
              shrinkWrap: true,
              children: <Widget>[
                ListTile(
                  title: Text(
                    "Alarms",
                    style: AppFont.getCircular18Style(),
                  ),
                  subtitle: Text(
                    "Allow alarms in Do not Disturb mode",
                    style:
                        AppFont.getRoboto14Style(color: AppColor.appGreyColor),
                  ),
                  trailing: Checkbox(
                    activeColor: AppColor.primaryColor,
                    value: model.isDndOn,
                    onChanged: model.setDnd,
                  ),
                ),
                ListTile(
                  title: Text(
                    "Overlay",
                    style: AppFont.getCircular18Style(),
                  ),
                  subtitle: Text("Show upon other apps",
                      style: ThemeHelper.body1Style(context)
                          .copyWith(color: AppColor.appGreyColor)),
                  trailing: Checkbox(
                    activeColor: AppColor.primaryColor,
                    value: SettingProvider.isOverlay,
                    onChanged: model.setOverlay,
                  ),
                ),
                ListTile(
                  title: Text(
                    "Weekend Streak",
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
                    "Colorful Theme",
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
                    "Privacy Policy",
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
                    "Copyright License",
                    style: AppFont.getCircular18Style(),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CopyrightScreen()),
                  ),
                ),
                ListTile(
                  title: Text(
                    "Contact Us",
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
        );
      },
    );
  }
}
