import 'package:flutter/cupertino.dart';

Widget getAppBarWidget(BuildContext context, Widget child, {height = 120.0}) {
  return SafeArea(
    child: Container(
      width: MediaQuery.of(context).size.width,
//      decoration: BoxDecoration(border: Border.all()),
      height: height,
      child: Center(
        child: child,
      ),
    ),
  );
}
