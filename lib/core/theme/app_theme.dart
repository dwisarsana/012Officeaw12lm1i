import 'package:flutter/cupertino.dart';

class AppTheme {
  // Color System
  static const Color cream = Color(0xFFFDFBF7);
  static const Color softBeige = Color(0xFFEFEBE4);
  static const Color sageGreen = Color(0xFF869D84);
  static const Color mochaBrown = Color(0xFF5D4A3D);
  static const Color glassWhite = Color(0xCCFFFFFF);
  static const Color espresso = Color(0xFF2C221C);
  static const Color errorRed = CupertinoColors.destructiveRed;

  static const CupertinoThemeData lightTheme = CupertinoThemeData(
    primaryColor: sageGreen,
    primaryContrastingColor: cream,
    scaffoldBackgroundColor: cream,
    barBackgroundColor: glassWhite,
    textTheme: CupertinoTextThemeData(
      primaryColor: espresso,
      textStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: espresso,
        fontSize: 17,
        letterSpacing: -0.41,
      ),
      navTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: espresso,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.41,
      ),
      navLargeTitleTextStyle: TextStyle(
        fontFamily: '.SF Pro Display',
        color: mochaBrown,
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
    color: softBeige,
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
