import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: <Widget>[
        ListTile (
          title: Text("Alarms"),
          subtitle: Text("Allow alarms in Do not Disturb mode"),
          trailing: Checkbox(
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Overlay"),
          subtitle: Text("Show upon other apps"),
          trailing: Checkbox(
            value: false,
            onChanged: (value) {

            },

          ),

        ),
        ListTile (
          title: Text("Weekend Streak"),
          trailing: Checkbox(
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Colorful Theme"),

          trailing: Checkbox(
            value: false,
            onChanged: (value) {

            },
          ),

        ),
        ListTile (
          title: Text("Privacy Policy"),
        ),
        ListTile (
          title: Text("Copyright License"),
        ),
        ListTile (
          title: Text("Contact Us"),
          subtitle: Text("behendapp@gmail.com"),
        )
      ],

    );
  }


}
