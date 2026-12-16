import 'dart:ui';

/// Every colour the screens use that is NOT already a role in
/// `theme/wedlock_theme.dart` (WedlockLight / WedlockDark / WedlockExclusive),
/// `wedlock_colours.dart` (WedlockIntroDark) or `app_color.dart` (AppColor).
///
/// These came from older screens, each written with its own hex literal.
/// Collected here so there is one place to see — and later merge — them.
/// Rule from the patch kit (section 03): no new `Color(0x…)` in lib/;
/// add a name here or, better, use a theme role.
abstract final class WedlockPalette {
  // ---- Neutrals (text and lines on light pages) ----------------------------
  static const Color ink        = Color(0xFF171A1F); // headings on profile
  static const Color gray700    = Color(0xFF344054); // body text, profile values
  static const Color gray700a80 = Color.fromRGBO(52, 64, 84, 0.8);
  static const Color gray600    = Color(0xFF475467);
  static const Color gray550    = Color(0xFF667085);
  static const Color gray500    = Color(0xFF838E9E); // secondary labels
  static const Color hint       = Color(0xFF64737D); // input hints
  static const Color slate800   = Color(0xFF1E293B);
  static const Color slate700   = Color(0xFF42526B);
  static const Color slate600   = Color(0xFF4C5C66);
  static const Color slate550   = Color(0xFF495963);
  static const Color slate500   = Color(0xFF64748B);
  static const Color navy900    = Color(0xFF061C3D); // chip label
  static const Color gray300    = Color(0xFFCDD2D8);
  static const Color chipIdle   = Color(0xFFE6E8EC); // idle chip / divider
  static const Color gray100    = Color(0xFFF0F0F0);
  static const Color gray50     = Color(0xFFF5F4F4);
  static const Color gray25     = Color.fromRGBO(245, 246, 247, 1);
  static const Color slate100   = Color(0xFFF1F5F9);

  // ---- Blues ---------------------------------------------------------------
  static const Color blue900    = Color(0xFF00597C);
  static const Color blue800    = Color(0xFF0A5E82);
  static const Color blue700    = Color(0xFF0077B6);
  static const Color blue600    = Color(0xFF007EB0);
  static const Color cyan500    = Color(0xFF00B4D8);
  static const Color blue100    = Color.fromRGBO(225, 238, 255, 1);
  static const Color brand20    = Color.fromRGBO(0, 126, 175, 0.2); // secondaryColor at 20%
  static const Color blue75     = Color.fromRGBO(176, 215, 230, 1);
  static const Color cyan50     = Color(0xFFCAF0F8);
  static const Color blue50     = Color(0xFFEAF2FF);
  static const Color blue25     = Color(0xFFF0F5FF); // = fromRGBO(240,245,255)
  static const Color blueGray50 = Color(0xFFE5ECF4);
  static const Color teal50     = Color(0xFFD6E8F1);

  // ---- Purples (Exclusive) -------------------------------------------------
  static const Color purple700  = Color(0xFF53389E);
    static const Color purple50   = Color(0xFFF4F1FA);
  static const Color purple100  = Color(0xFFE0D8EC);
  static const Color navPill    = Color(0xFFEDE6F5); // selected tab pill
  static const Color track      = Color(0xFFDCD6E6); // progress bar track
  static const Color lavender50 = Color.fromRGBO(241, 235, 255, 1);

  // ---- Status and accents --------------------------------------------------
  static const Color green600   = Color(0xFF0F9918);
  static const Color green50    = Color(0xFFE7F5E8);
  static const Color pink500    = Color(0xFFF249C8);
  static const Color pink50     = Color(0xFFFEEDFA);
  static const Color cream      = Color.fromRGBO(255, 244, 222, 1);

  // ---- White overlays ------------------------------------------------------
  static const Color white90    = Color(0xE6FFFFFF);
  static const Color white85    = Color(0xD9FFFFFF);
}
