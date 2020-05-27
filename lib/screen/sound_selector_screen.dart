import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SoundSelectorScreen extends StatelessWidget{


  @override
  Widget build(BuildContext context) {
   return Scaffold(
appBar: AppBar(
  title: Text("Games", style: ThemeHelper.body1Style(context).copyWith(fontWeight: FontWeight.bold)),
  centerTitle: true,
  backgroundColor: AppColor.appBackgroundColor,
  elevation: 0.0,
  iconTheme: IconThemeData(
      color: AppColor.appGreyColor
  ),
)

  }

}