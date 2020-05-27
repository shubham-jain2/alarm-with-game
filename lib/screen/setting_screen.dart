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
          title: ThemeHelper.heading4Text(context, "Alarms"),
          subtitle: Text("Allow alarms in Do not Disturb mode", style: ThemeHelper.body1Style(context).copyWith(color: AppColor.appGreyColor),),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: true,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: ThemeHelper.heading4Text(context, "Overlay"),
          subtitle: Text("Show upon other apps", style: ThemeHelper.body1Style(context).copyWith(color: AppColor.appGreyColor)),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: false,
            onChanged: (value) {

            },

          ),

        ),
        ListTile (
          title: ThemeHelper.heading4Text(context,"Weekend Streak"),
          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            focusColor: AppColor.appGreyColor,
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: ThemeHelper.heading4Text(context, "Colorful Theme"),

          trailing: Checkbox(
            activeColor: AppColor.primaryColor,
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: ThemeHelper.heading4Text(context, "Privacy Policy"),
        ),
        ListTile (
          title: ThemeHelper.heading4Text(context, "Copyright License"),
        ),
        ListTile (
          title: ThemeHelper.heading4Text(context, "Contact Us"),
          subtitle: Text("behendapp@gmail.com", style: ThemeHelper.body1Style(context).copyWith(color: AppColor.appGreyColor)),
        )
      ],

    );
  }


}
