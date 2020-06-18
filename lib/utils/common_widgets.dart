import 'package:flutter/material.dart';
import 'package:showcaseview/get_position.dart';

import 'app_color.dart';

class CommonWidgets {
  static Widget getArrowWidget(
      String contentOrientation, GlobalKey key, _alarmScreenState) {
    GetPosition position = GetPosition(key: key);
    AnimationController _slideAnimationController;

    _slideAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: _alarmScreenState,
    )..addStatusListener((AnimationStatus status) {
        if (status == AnimationStatus.completed) {
          _slideAnimationController.reverse();
        }
        if (_slideAnimationController.isDismissed) {
          // for disabling animation
          /* if (!widget.disableAnimation) {*/
          _slideAnimationController.forward();
          // }
        }
      });

    var _slideAnimation = CurvedAnimation(
      parent: _slideAnimationController,
      curve: Curves.easeInOut,
    );

    final contentOffsetMultiplier = contentOrientation == "BELOW" ? 1.0 : -1.0;
    bool isArrowUp = contentOffsetMultiplier == 1.0 ? true : false;
    final contentFractionalOffset = contentOffsetMultiplier.clamp(-1.0, 0.0);
    return Positioned(
      top: isArrowUp ? position.getBottom() : position.getTop() - 1,
      left: position.getCenter() - 24,
      child: FractionalTranslation(
        translation: Offset(0.0, contentFractionalOffset),
        child: SlideTransition(
          position: Tween<Offset>(
            begin: Offset(0.0, contentFractionalOffset / 5),
            end: Offset(0.0, 0.150),
          ).animate(_slideAnimation),
          child: isArrowUp
              ? Icon(
                  Icons.arrow_drop_up,
                  color: AppColor.showCaseBackgroundColor,
                  size: 50,
                )
              : Icon(
                  Icons.arrow_drop_down,
                  color: AppColor.showCaseBackgroundColor,
                  size: 50,
                ),
        ),
      ),
    );
  }

  static Widget iconWidget() {
    return RichText(
      /*overflow: TextOverflow.visible,*/
      /*textDirection: TextDirection.,*/
      text: TextSpan(
        text: String.fromCharCode(Icons.arrow_drop_up.codePoint),
        style: TextStyle(
          inherit: false,
          color: AppColor.showCaseBackgroundColor,
          fontSize: 10.0,
          fontFamily: Icons.arrow_drop_up.fontFamily,
          package: Icons.arrow_drop_up.fontPackage,
        ),
      ),
    );
  }
}
