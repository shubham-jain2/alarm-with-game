import 'package:behend/provider/setting_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:flutter/cupertino.dart';

Widget getAppBarWidget(
    BuildContext context, SettingProvider provider, Widget child,
    {forSetting = false}) {
  var isColorTheme = provider?.activateColorfulTheme??false;
  if (forSetting) {
    isColorTheme = false;
  }
  return SafeArea(
    child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
        child: Container(
            // margin: EdgeInsets.only(top: 40),
            decoration: BoxDecoration(
                // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.0), bottomRight: Radius.circular(20.0)),
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.7, 1.0],
                    colors: isColorTheme
                        ? [
                            AppColor.primaryColor,
                            AppColor.primaryColor.withOpacity(0.0)
                          ]
                        : [
                            AppColor.appBackgroundColor,
                            AppColor.appBackgroundColor.withOpacity(0.3)
                          ])),
            width: MediaQuery.of(context).size.width,
            height: 120,
            child: child)),
  );
}
