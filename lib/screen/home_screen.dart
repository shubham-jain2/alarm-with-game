import 'package:behend/provider/home_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:behend/utils/prefrence_keys.dart';
import 'package:behend/utils/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    if (!AppPreferenceUtil().readBool(PreferenceKeys.isFreshPreviously)){
      AppPreferenceUtil().writeString(PreferenceKeys.alarms,
          '[{"id":null,"title":"New Alarm ","time":"07:00 AM","isReminder":false,"days":"[0,1,2,3,4,5]","isActive":false,"gameType":3}]');
        AppPreferenceUtil().writeBool(PreferenceKeys.isFreshPreviously, true);
    }


   return Consumer<SettingProvider>(
     builder: (context, s, child){
       return ChangeNotifierProvider(
         create: (context) => HomeProvider(),
         child: Consumer<HomeProvider>(
           builder: (context, model, child) {
             return Scaffold(
               body: Container(

                 child: Column(
                   children: <Widget>[
                     Center(child: Padding(
                       padding: const EdgeInsets.only(top: 50.0, bottom: 20.0),
                       child: Image.asset(AppImages.logo),
                     )),
                     model.child,
                   ],
                 ),
                 decoration: BoxDecoration(
                   gradient: getLinerGradient(s)
                   ),
               ), // new
               bottomNavigationBar: BottomNavigationBar(
                 backgroundColor: AppColor.appBackgroundColor,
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
     },
   );
  }



}

LinearGradient getLinerGradient(SettingProvider model) {
  return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.center,
      colors: [
        model.activateColorfulTheme ? AppColor.primaryColor : AppColor.appBackgroundColor,
        AppColor.appBackgroundColor]
  );
}

Widget getAppBar(BuildContext context, {String title = "", bool showRightAction = false, Function onTapRightAction}) {
  return SafeArea(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      //mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back, color: AppColor.appGreyColor,),
        ),
        Text(title, style: AppFont.getCircular18Style(),),
        if (showRightAction)
        GestureDetector(
          onTap: onTapRightAction,
          child: Padding(
            padding:  EdgeInsets.only(right: 20.0),
            child: Container(

              alignment: Alignment.center,
              height: 30,
                width: 60,
              child: Text("Save", style: AppFont.getRoboto12Style(color: Colors.white),),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColor.primaryColor,
              ),
            ),
          ),
        ),
        if (!showRightAction)
          SizedBox(width: 30,)
      ],
    ),
  );


}