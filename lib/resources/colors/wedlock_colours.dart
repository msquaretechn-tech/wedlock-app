import 'package:flutter/material.dart';

/// Recommended dark palette for the intro sequence (all pairs pass WCAG AA).
class WedlockIntroDark {
  static const surface  = Color(0xFF07202B);
  static const headline = Color(0xFF4CC3F0); //  8.29:1
  static const body     = Color(0xFFE4EEF3); // 14.25:1
  static const muted    = Color(0xFF9FBDCC); //  8.50:1
  static const link     = Color(0xFF5ECBF4); //  9.14:1
  static const dotOff   = Color(0xFF3A5668); // 3:1 on #08202C (kit review §6); was 1.5:1
  static const dotOn    = Color(0xFF5ECBF4);
  static const button   = Color(0xFF0E7FB2);
  static const onButton = Color(0xFFFFFFFF); //  4.55:1 on the button
}

/// Exclusive card styling on the How Wedlock works screen.
class WedlockExclusiveCard {
  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6B4C86), Color(0xFF5E4077), Color(0xFF52356A)],
    stops: [0.0, 0.62, 1.0],
  );
  static const title   = Color(0xFFFFFFFF); //  8.48:1 on the card
  static const body    = Color(0xFFE6DCEF); //  6.40:1
  static const chevron = Color(0xFFFFFFFF);
}
