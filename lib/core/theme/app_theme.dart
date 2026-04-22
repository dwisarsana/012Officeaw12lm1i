import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color System
  static const Color cream = Color(0xFFFDFBF7);
  static const Color softBeige = Color(0xFFEFEBE4);
  static const Color sageGreen = Color(0xFF869D84);
  static const Color mochaBrown = Color(0xFF5D4A3D);
  static const Color glassWhite = Color(0xCCFFFFFF);
  static const Color espresso = Color(0xFF2C221C);
  static const Color errorRed = CupertinoColors.destructiveRed;

  static CupertinoThemeData get lightTheme {
    final baseTextStyle = GoogleFonts.inter(
      color: espresso,
      letterSpacing: -0.41,
    );

    return CupertinoThemeData(
      primaryColor: sageGreen,
      primaryContrastingColor: cream,
      scaffoldBackgroundColor: cream,
      barBackgroundColor: glassWhite,
      textTheme: CupertinoTextThemeData(
        primaryColor: espresso,
        textStyle: baseTextStyle.copyWith(fontSize: 17),
        navTitleTextStyle: baseTextStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        navLargeTitleTextStyle: baseTextStyle.copyWith(
          color: mochaBrown,
          fontSize: 34,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.37,
        ),
      ),
    );
  }

  static const BoxDecoration glassBoxDecoration = BoxDecoration(
    color: glassWhite,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(32),
      topRight: Radius.circular(16),
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(32),
    ),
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
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(32),
      topRight: Radius.circular(16),
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(32),
    ),
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: CupertinoColors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(32),
      topRight: Radius.circular(16),
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(32),
    ),
    boxShadow: [
      BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4)),
    ],
  );
}
