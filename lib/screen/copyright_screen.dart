import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

class CopyrightScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
  return Scaffold(
    appBar:  AppBar(
      title: Text("Copyright License", style: AppFont.getCircular20Style()),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      iconTheme: IconThemeData(
          color: AppColor.appGreyColor
      ),
    ),
    body: Container(),
  );;

  }


}