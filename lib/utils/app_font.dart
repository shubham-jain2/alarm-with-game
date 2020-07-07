import 'package:behend/utils/app_color.dart';
import 'package:flutter/material.dart';

class AppFont {
  static getCircular48Style({Color color}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 48.0,
        color: color ?? AppColor.appBlackColor);
  }

  static getCircular40Style({Color color, isBold = false}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 40.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
  }

  static getCircular26Style({Color color}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 26.0,
        color: color ?? AppColor.appBlackColor);
  }

  static getCircular20Style({Color color, isBold = false}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 20.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
  }

  static getCircular18Style({Color color, bool isBold = false}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 18.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
  }

  static getCircular16Style({Color color}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 16.0,
        color: color ?? AppColor.appBlackColor);
  }

  static TextStyle getCircular14Style({Color color, bool isBold = false}) {
    return TextStyle(
        fontFamily: "Circular",
        fontSize: 14.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
  }

  static TextStyle getRoboto14Style({Color color, bool isBold = false}) {
    return TextStyle(
        fontFamily: "Roboto",
        fontSize: 14.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal);
  }

  static getRoboto12Style({Color color}) {
    return TextStyle(
        fontFamily: "Roboto",
        fontSize: 12.0,
        color: color ?? AppColor.appBlackColor,
        fontWeight: FontWeight.bold);
  }
}
