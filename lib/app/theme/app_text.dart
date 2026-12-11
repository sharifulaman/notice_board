import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Inter for English, Noto Sans Bengali as fallback for Bangla.
/// Fonts load at runtime on first use; offline they fall back to the system font.
class AppText {
  AppText._();

  static TextStyle style({
    double? fontSize,
    double? height,
    FontWeight? fontWeight,
    Color? color,
  }) => GoogleFonts.inter(
    fontSize: fontSize,
    height: height,
    fontWeight: fontWeight,
    color: color,
  ).copyWith(fontFamilyFallback: [GoogleFonts.notoSansBengali().fontFamily!]);
}
