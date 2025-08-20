import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Created by Balaji Malathi on 8/19/2025 at 11:35.
class TextTypoGraphy {
  static TextTypoGraphy? _instance;

  static TextTypoGraphy? get instance {
    _instance ??= TextTypoGraphy._init();
    return _instance;
  }

  TextTypoGraphy._init();

  static String bodyFontString = "Gabarito";
  static String displayFontString = "Merriweather";

  final displayLarge = GoogleFonts.getFont(
    displayFontString,
    fontSize: 93,
    fontWeight: FontWeight.w300,
    letterSpacing: -1.5,
  );

  final displayMedium = GoogleFonts.getFont(
    displayFontString,
    fontSize: 58,
    fontWeight: FontWeight.w300,
    letterSpacing: -0.5,
  );

  final displaySmall = GoogleFonts.getFont(
    displayFontString,
    fontSize: 46,
    fontWeight: FontWeight.w400,
  );

  final headlineLarge = GoogleFonts.getFont(
    displayFontString,
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.0,
  );

  final headlineMedium = GoogleFonts.getFont(
    displayFontString,
    fontSize: 33,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  final headlineSmall = GoogleFonts.getFont(
    displayFontString,
    fontSize: 23,
    fontWeight: FontWeight.w400,
  );

  final titleLarge = GoogleFonts.getFont(
    displayFontString,
    fontSize: 19,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.15,
  );

  final titleMedium = GoogleFonts.getFont(
    displayFontString,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.15,
  );

  final titleSmall = GoogleFonts.getFont(
    displayFontString,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  final bodyLarge = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.5,
  );

  final bodyMedium = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  final bodySmall = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.4,
  );

  final labelLarge = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  final labelMedium = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.5,
  );

  final labelSmall = GoogleFonts.getFont(
    bodyFontString,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.5,
  );


  TextTheme get textTheme => TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
