import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/screen/alarm_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/custom_switch.dart';
import 'package:flutter/material.dart';

class SwitchExample extends StatefulWidget {
  @override
  _SwitchExampleState createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
            child:_getToolTip()),
      ),
    );
  }

  _getSwitch() {
    return CustomSwitch(
      value: false,
      activeColor: Colors.red,
      color: Colors.blue,
    );
  }

  _getToolTip() {
    return Column(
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
          child: Text(
            "tipDefaultString",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColor.showTextColor,
                fontSize: 14,
                fontFamily: "Circular",
                fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
