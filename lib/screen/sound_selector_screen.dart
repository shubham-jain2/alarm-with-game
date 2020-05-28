import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SoundSelectorScreen extends StatelessWidget{


  @override
  Widget build(BuildContext context) {
   return Scaffold(
appBar: AppBar(
  title: Text("Sound", style: AppFont.getCircular20Style()),
  centerTitle: true,
  backgroundColor: AppColor.appBackgroundColor,
  elevation: 0.0,
  iconTheme: IconThemeData(
      color: AppColor.appGreyColor
  ),
),
body: Padding(
  padding:  EdgeInsets.only(left: 20.0),
  child:   ListView.builder(
         itemBuilder: (context, index){

           if (index == 0 ){
             return Text("Device Sound", style: AppFont.getRoboto14Style(color: AppColor.primaryColor, isBold: true),);
           }

         return ListTile(
           title: Text(index.toString(), style: AppFont.getCircular18Style(),),
           leading: Image.asset(AppIcons.music),);





     },


      itemCount: 4),
),
    );
  }

}