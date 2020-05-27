import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: <Widget>[
        ListTile (
          title: Text("Alarms", style: AppFont.getCircular18Style(),),
          subtitle: Text("Allow alarms in Do not Disturb mode", style: AppFont.getRoboto14Style(color: AppColor.appGreyColor),),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: true,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Overlay", style: AppFont.getCircular18Style(),),
          subtitle: Text("Show upon other apps", style: ThemeHelper.body1Style(context).copyWith(color: AppColor.appGreyColor)),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: false,
            onChanged: (value) {

            },

          ),

        ),
        ListTile (
          title: Text("Weekend Streak", style: AppFont.getCircular18Style(),),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            focusColor: AppColor.appGreyColor,
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Colorful Theme", style: AppFont.getCircular18Style(),),

          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Privacy Policy", style: AppFont.getCircular18Style(),)

        ),
        ListTile (
          title: Text("Copyright License", style: AppFont.getCircular18Style(),),
        ),
        ListTile (
          title:  Text("Contact Us", style: AppFont.getCircular18Style(),),
          subtitle: Text("behendapp@gmail.com", style: AppFont.getRoboto14Style(color: AppColor.appGreyColor)),
        )
      ],

    );
  }


}
