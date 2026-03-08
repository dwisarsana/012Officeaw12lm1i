import 'package:flutter/cupertino.dart';

class AppTheme {
  // Color System
  static const Color pearlWhite = Color(0xFFF6F7F8);
  static const Color softGraphite = Color(0xFFE8EAED);
  static const Color steelBlue = Color(0xFF4A6FA5);
  static const Color slateGray = Color(0xFF3A3F45);
  static const Color glassWhite = Color(0xCCFFFFFF);
  static const Color deepCharcoal = Color(0xFF2B2F34);
  static const Color errorRed = CupertinoColors.destructiveRed;

  static const CupertinoThemeData lightTheme = CupertinoThemeData(
    primaryColor: steelBlue,
    primaryContrastingColor: pearlWhite,
    scaffoldBackgroundColor: pearlWhite,
    barBackgroundColor: glassWhite,
    textTheme: CupertinoTextThemeData(
      primaryColor: deepCharcoal,
      textStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: deepCharcoal,
        fontSize: 17,
        letterSpacing: -0.41,
      ),
      navTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.41,
      ),
      navLargeTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: slateGray,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.37,
      ),
    ),
  );

  static const BoxDecoration glassBoxDecoration = BoxDecoration(
    color: glassWhite,
    borderRadius: BorderRadius.all(Radius.circular(28)),
    boxShadow: [
      BoxShadow(
        color: Color(0x1A000000),
        blurRadius: 20,
        offset: Offset(0, 10),
      ),
    ],
  );

  static const BoxDecoration graphiteBoxDecoration = BoxDecoration(
    color: softGraphite,
    borderRadius: BorderRadius.all(Radius.circular(28)),
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: CupertinoColors.white,
    borderRadius: BorderRadius.all(Radius.circular(28)),
    boxShadow: [
      BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4)),
    ],
  );
}
