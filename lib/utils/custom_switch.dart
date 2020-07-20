import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color color;

  const CustomSwitch(
      {Key key, this.value, this.onChanged, this.activeColor, this.color})
      : super(key: key);

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch>
    with SingleTickerProviderStateMixin {
  Animation _moveAnimation;
  Animation _colorAnimation;
  AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 1200));
    _moveAnimation = AlignmentTween(
            begin: widget.value ? Alignment.centerRight : Alignment.centerLeft,
            end: widget.value ? Alignment.centerLeft : Alignment.centerRight)
        .animate(CurvedAnimation(
            parent: _animationController, curve: Curves.linear));
    _colorAnimation = ColorTween(
            begin: widget.value ? widget.activeColor : AppColor.switchTrackColor,
            end: widget.value ? AppColor.switchTrackColor : widget.activeColor)
        .animate(CurvedAnimation(
            parent: _animationController, curve: Curves.linear));
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return GestureDetector(
            onTap: () {
              if (_animationController.isCompleted) {
                _animationController.reverse();
              } else {
                _animationController.forward();
              }
              widget.onChanged(!widget.value);
            },
            child: Container(
              alignment: _moveAnimation.value,
              width: 60.0,
              height: 35.0,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: _colorAnimation.value),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Container(
                  width: 25.0,
                  height: 25.0,
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.0),
                    child: _moveAnimation.value == Alignment.centerLeft
                        ? Image.asset(AppIcons.inactive_thumb)
                        : Image.asset(
                      AppIcons.activeThumbImage1,
                      color: widget.color,
                    ),
                  ),
                  decoration:
                      BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
