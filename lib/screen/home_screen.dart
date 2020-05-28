import 'package:behend/provider/home_provider.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
   return ChangeNotifierProvider(
       create: (context) => HomeProvider(),
      child: Consumer<HomeProvider>(
       builder: (context, model, child) {
         return Scaffold(
           body: SafeArea(
             child: Container(
               color: AppColor.appBackgroundColor,
               child: Column(
                 children: <Widget>[
                   Center(child: Image.asset(AppImages.logo)),
                   SizedBox(height: 20.0,),
                   model.child,
                 ],
               ),
             ),
           ), // new
           bottomNavigationBar: BottomNavigationBar(
             elevation: 0.0,
             onTap: model.setCurrentIndex,
             currentIndex: model.currentIndex, // new
             items: [
               BottomNavigationBarItem(
                 icon: Image.asset(AppIcons.alarmInactive),
                 activeIcon: Image.asset(AppIcons.alarmActive),
                   title: Text("")
               ),
               BottomNavigationBarItem(
                 icon: Image.asset(AppIcons.statsInActive),
                 activeIcon: Image.asset(AppIcons.statsActive),
                   title: Text("")
               ),
               BottomNavigationBarItem(
                   icon: Image.asset(AppIcons.settingInActive),
                 activeIcon: Image.asset(AppIcons.settingActive),
                   title: Text("")
               )
             ],
           ),

         );
       },

     ),
   );
  }



}