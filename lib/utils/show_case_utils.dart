import 'package:flutter/cupertino.dart';
import 'package:showcaseview/showcase_widget.dart';

class ShowCaseUtils {
//  static int maxRetryCount = 10000;

  static Future<bool> showCaseAvailable(
      BuildContext context, List<GlobalKey> widgets) async {
    if (widgets == null || widgets.length == 0) {
      return false;
    }

    int retryCount = 0;

//    while (widgets.first.currentWidget == null) {
//      if (retryCount >= maxRetryCount) return false;
//
//      await Future.delayed(Duration(milliseconds: 10));
//      retryCount += 1;
//    }

    List<GlobalKey> showableWidgets =
        widgets.where((item) => item.currentWidget != null).toList();
    if (showableWidgets.length > 0) {
      ShowCaseWidget.of(context).startShowCase(showableWidgets);

      return true;
    } else
      return false;

//    return false;
  }

//  static Future<bool> showCaseAvailable(
//      BuildContext context, List<GlobalKey> widgets) async {
//    if (widgets == null || widgets.length == 0) return false;
//
////    int retryCount = 0;
////
////    while (widgets.first.currentWidget == null) {
////      if (retryCount >= maxRetryCount) return false;
////
////      await Future.delayed(Duration(seconds: 2));
////      retryCount += 1;
////    }
//
//    List<GlobalKey> showableWidgets =
//        widgets.where((item) => item.currentWidget != null).toList();
//    if (showableWidgets.length > 0) {
//      ShowCaseWidget.of(context).startShowCase(showableWidgets);
//      return true;
//    }
//
//    return false;
//  }
}
