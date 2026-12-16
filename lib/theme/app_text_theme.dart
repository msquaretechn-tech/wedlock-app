import 'package:flutter/material.dart';

class WedlockType {
  WedlockType._();

  static const String family = 'Poppins';

  /// Poppins carries no Vietnamese. Without this, a name like Nguyễn renders as
  /// empty boxes. Characters Poppins lacks fall through to the system font.
  static const List<String> fallback = <String>['Roboto'];

  // ---- ink -------------------------------------------------------------
  // Every value below is measured against the background it sits on and meets
  // WCAG AA (4.5:1) for normal text.
  static const Color heading = Color(0xFF07202B); // 16.8:1 on white
  static const Color body = Color(0xFF4C5C66); //  6.9:1 on white
  static const Color muted = Color(0xFF64737D); //  4.9:1 on white
  static const Color chipInk = Color(0xFF495963); //  6.6:1 on #F1F5F7
  static const Color onFilled = Color(0xFFFFFFFF); //  4.6:1 on #007EB0

  static TextStyle _s(
    double size,
    FontWeight weight,
    double height,
    Color colour, [
    double letterSpacing = 0,
  ]) =>
      TextStyle(
        fontFamily: family,
        fontFamilyFallback: fallback,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: colour,
      );

  // ---- the scale -------------------------------------------------------
  static final TextTheme textTheme = TextTheme(
    displaySmall: _s(28, FontWeight.w600, 1.20, heading, -0.4),
    headlineMedium: _s(24, FontWeight.w600, 1.25, heading, -0.3),
    headlineSmall: _s(20, FontWeight.w600, 1.30, heading, -0.2),
    titleLarge: _s(17, FontWeight.w600, 1.30, heading),
    titleMedium: _s(15, FontWeight.w600, 1.35, heading),
    bodyLarge: _s(15, FontWeight.w400, 1.55, body),
    bodyMedium: _s(14, FontWeight.w400, 1.50, body),
    bodySmall: _s(13, FontWeight.w400, 1.45, muted),
    labelLarge: _s(15, FontWeight.w600, 1.20, heading, 0.2),
    labelMedium: _s(13, FontWeight.w500, 1.20, chipInk, 0.1),
    labelSmall: _s(12, FontWeight.w500, 1.40, muted, 0.2),
  );

  static final TextStyle filledButtonLabel =
      _s(15, FontWeight.w600, 1.20, onFilled, 0.2);

  static final ElevatedButtonThemeData filledButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF007EB0),
      foregroundColor: onFilled,
      textStyle: filledButtonLabel,
      minimumSize: const Size(0, 48),
      shape: const StadiumBorder(),
      elevation: 0,
    ),
  );
}
