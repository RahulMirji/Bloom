import 'package:flutter/material.dart';

/// Central palette mirroring the reference "Orally" design.
class AppColors {
  static const ink = Color(0xFF1A1A2E);
  static const slate900 = Color(0xFF0F172A);
  static const slate800 = Color(0xFF1E293B);
  static const slate500 = Color(0xFF64748B);
  static const slate400 = Color(0xFF94A3B8);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate200 = Color(0xFFE2E8F0);

  static const purple = Color(0xFF9333EA);
  static const violet = Color(0xFFA78BFA);
  static const indigo = Color(0xFF818CF8);
  static const pink = Color(0xFFEC4899);
  static const pink400 = Color(0xFFF472B6);
  static const blue = Color(0xFF3B82F6);
  static const blue300 = Color(0xFF93C5FD);
  static const violet300 = Color(0xFFC4B5FD);
  static const pink300 = Color(0xFFF9A8D4);

  /// Very subtle lavender used for the photo card.
  static const cardLavender = Color(0xFFF5F1FC);
}

const String kFontFamily = 'SF Pro Display';

/// Brand gradient used on accent pills and circles.
const brandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.pink400, AppColors.violet, AppColors.indigo],
);

TextTheme buildTextTheme(TextTheme base) =>
    base.apply(fontFamily: kFontFamily);

/// Helper that builds an SF Pro Display [TextStyle].
///
/// SFNS is a variable font, so the requested [weight] is also applied through
/// the `wght` axis via [FontVariation] to get accurate Display weights
/// (e.g. 600 Semibold) rather than a faux-bold fallback.
TextStyle poppins({
  double size = 14,
  FontWeight weight = FontWeight.w500,
  Color color = AppColors.slate800,
  double? height,
  double? letterSpacing,
  FontStyle? fontStyle,
}) {
  return TextStyle(
    fontFamily: kFontFamily,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    fontStyle: fontStyle,
    fontVariations: [FontVariation('wght', _wght(weight))],
  );
}

double _wght(FontWeight w) => ((w.index + 1) * 100).toDouble();
