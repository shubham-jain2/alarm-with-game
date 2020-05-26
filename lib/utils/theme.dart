import 'package:flutter/material.dart';

part 'colors.dart';


/// App Main Theme
ThemeData buildTheme() {
  return ThemeData(
      primaryColor: kColorWhite,
      accentColor: kColorOrange,
      brightness: Brightness.light,
      fontFamily: 'MierB',
      textTheme: TextTheme(
        display1: TextStyle(
            color: kColorBlack, fontSize: 30, fontWeight: FontWeight.bold),
      ),
      appBarTheme: AppBarTheme(
          elevation: 0, iconTheme: IconThemeData(color: kColorOrange)));

  final ThemeData base = ThemeData.light();
  return base.copyWith(
      primaryColor: kColorWhite,
      accentColor: kColorOrange,
      brightness: Brightness.light,
      appBarTheme: AppBarTheme(
          elevation: 0, iconTheme: IconThemeData(color: kColorOrange)));
}

TextStyle textStyleButtonSmaller() {
  return TextStyle(
    fontFamily: 'Whitney Book',
    fontSize: 15.0,
  );
}
