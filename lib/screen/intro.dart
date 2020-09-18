import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:intro_slider/slide_object.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:after_layout/after_layout.dart';

class Intro extends StatefulWidget {
  @override
  _IntroState createState() => _IntroState();
}

class _IntroState extends State<Intro> with AfterLayoutMixin<Intro> {
  @override
  void afterFirstLayout(BuildContext context) {
    checkFirstScreen();
  }

  Future checkFirstScreen() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    bool isFirstRun = _prefs.getBool("isFirstRun");
    if (isFirstRun == true || isFirstRun == null) {
      // Navigator.of(context).pushReplacement(
      //     new MaterialPageRoute(builder: (context) => Intro()));
    } else {
      Navigator.of(context).pushReplacement(
          new MaterialPageRoute(builder: (context) => HomeScreen()));
    }
  }

  List<Slide> slides = new List();

  @override
  void initState() {
    super.initState();
    slides.add(
      new Slide(
        backgroundImage: "assets/images/intro-slider/1.png",
        backgroundImageFit: BoxFit.fill,
        backgroundColor: Colors.transparent,
        backgroundOpacity: 0.0,
      ),
    );
    slides.add(
      new Slide(
        backgroundImage: "assets/images/intro-slider/2.png",
        backgroundImageFit: BoxFit.fill,
        backgroundColor: Colors.transparent,
        backgroundOpacity: 0.0,
      ),
    );
    slides.add(
      new Slide(
        backgroundImage: "assets/images/intro-slider/3.png",
        backgroundImageFit: BoxFit.fill,
        backgroundColor: Colors.transparent,
        backgroundOpacity: 0.0,
      ),
    );
  }

  Future<void> onDonePress() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    await _prefs.setBool("isFirstRun", false);
    Navigator.of(context).pushReplacement(
        new MaterialPageRoute(builder: (context) => HomeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return IntroSlider(
      slides: slides,
      onDonePress: onDonePress,
      styleNameSkipBtn: TextStyle(color: AppColor.appBlackColor),
      styleNameDoneBtn: TextStyle(color: AppColor.appBlackColor),
      colorDot: AppColor.appBlackColor,
      colorActiveDot: AppColor.primaryColor,
    );
  }
}
