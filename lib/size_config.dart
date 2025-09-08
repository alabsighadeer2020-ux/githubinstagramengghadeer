import 'package:flutter/material.dart';
class SizeConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late double safeBlockHorizontal;
  static late double safeBlockVertical;
  static void init(BuildContext context) {
    MediaQueryData _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    double safeAreaHorizontal = _mediaQueryData.padding.left + _mediaQueryData.padding.right;
    double safeAreaVertical = _mediaQueryData.padding.top + _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth - safeAreaHorizontal) / 100;
    safeBlockVertical =  (screenHeight - safeAreaVertical) / 100;

  }
  static double wp(double percent) => safeBlockHorizontal * percent;
  static double hp(double percent) => safeBlockVertical * percent;
  static double ts(double percent) => safeBlockHorizontal * percent;
}