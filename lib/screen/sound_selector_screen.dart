import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SoundSelectorScreen extends StatelessWidget{


  @override
  Widget build(BuildContext context) {
   return Scaffold(
appBar: AppBar(
  title: Text("Sound", style: ThemeHelper.body1Style(context).copyWith(fontWeight: FontWeight.bold)),
  centerTitle: true,
  backgroundColor: AppColor.appBackgroundColor,
  elevation: 0.0,
  iconTheme: IconThemeData(
      color: AppColor.appGreyColor
  ),
),
body: ListView.separated(
       itemBuilder: (context, index){
         ListTile tile;
         if (index == 0 || index == 3){
           return Container();
         }
         if (index == 1){
           tile = ListTile(
             title: Text("Add New"),
             leading: Icon(Icons.add),
           );
         }else{
           tile = ListTile(
               title: Text(index.toString()),
         leading: Icon(Icons.add));
         }
         return tile;
   },
    separatorBuilder: (context, index) {

         return Text("Seprator", style: ThemeHelper.body1Style(context).copyWith(color: AppColor.primaryColor),);
    },

    itemCount: 4 + 2),
    );
  }

}