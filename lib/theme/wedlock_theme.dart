// Wedlock — one theme for the whole app.
//
// Every colour here was measured off the shipped screens, and every contrast
// figure in a comment was computed from the values, not estimated. WCAG AA
// needs 4.5:1 for normal text, 3:1 for large text and for controls.
//
// THE APP HAS THREE SURFACE FAMILIES. That is a deliberate design, not an
// accident, and the single most useful thing in this file is naming them:
//
//   Onboarding   dark navy    the five intro screens, How Wedlock works
//   Exclusive    purple       the Exclusive flow, start to criteria
//   App          light        the five tabs behind the bottom navigation
//
// Each has its own page, surface and text colours. Everything else — the
// type scale, spacing, radius, motion — is shared across all three, which is
// what keeps them feeling like one product rather than three.
//
// The rule that matters: on the two dark families a raised surface is
// LIGHTER than the page and needs no shadow, because there is nothing darker
// to cast onto. On the light family a card is barely lighter than the page,
// so it needs a hairline border or a soft shadow instead. Using a shadow on
// the dark families is the most common mistake when porting a light design,
// and it always looks muddy.

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

// ====================================================================== 1/3
// ONBOARDING — the dark navy family
// ====================================================================== 
abstract final class WedlockDark {
  /// The page. Already in use on the intro screens.
  static const Color page      = Color(0xFF08202C);

  /// Cards. 1.73:1 on the flat page, 1.47:1 at its worst row over the
  /// IntroBackground gradient (was #173D4B, which fell to 1.20:1 there).
  static const Color surface   = Color(0xFF1F495B);

  /// 1px card edge, 22% white. Keeps card edges legible over a gradient,
  /// where a fixed fill separates by a different amount on every row.
  static const Color cardBorder = Color(0x38FFFFFF);

  /// The Exclusive card on How Wedlock works. Same value as the Exclusive
  /// tier purple, so the card and the flow it opens cannot drift apart.
  static const Color surfaceExclusive = WedlockExclusive.page;

  static const Color line      = Color(0xFF1E4656);  // hairlines

  /// 15.0:1 on the page, 10.41:1 on a card.
  static const Color text      = Color(0xFFE8F4FE);

  /// 8.13:1 on the page. Do not go dimmer.
  static const Color textMuted = Color(0xFFA7B7C2);

  /// Headlines. 8.37:1.
  static const Color accent    = Color(0xFF4BC4F3);

  /// White on this is 5.72:1. The shipped #0D7FB3 is 4.46:1, under AA.
  static const Color buttonFill  = Color(0xFF0A6D9B);
  static const Color buttonLabel = Color(0xFFFFFFFF);

  /// Carousel dots. The shipped inactive dot is 1.53:1; this is 3.48:1.
  static const Color dotInactive = Color(0xFF557784);
  static const Color dotActive   = accent;
}

// ====================================================================== 2/3
// EXCLUSIVE — the purple family
// ====================================================================== 
abstract final class WedlockExclusive {
  static const Color page      = Color(0xFF61457F);

  /// Cards on the purple. 1.38:1 — measured off the criteria screen.
  static const Color surface   = Color(0xFF735D8E);

  /// 7.88:1 on the page.
  static const Color text      = Color(0xFFFFFFFF);

  /// 5.11:1 on the page.
  static const Color textMuted = Color(0xFFD6CCE4);

  /// On a coloured page the filled button is white and the label is dark.
  /// White fill is 7.88:1 against the page; the label is 11.18:1 on it.
  static const Color buttonFill  = Color(0xFFFFFFFF);
  static const Color buttonLabel = Color(0xFF4A2F63);
}

// ====================================================================== 3/3
// APP — the light family, behind the bottom navigation
// ====================================================================== 
abstract final class WedlockLight {
  /// Discover, Connections and Profile are already this. Messages is
  /// #F5FBFB and Plans is #F5F5F7 — three page colours across five tabs.
  static const Color page      = Color(0xFFFFFFFF);

  /// Cards. 1.11:1 on the page, so a card on the LIGHT family needs a
  /// border or a soft shadow. That is normal here and wrong on the dark ones.
  static const Color surface   = Color(0xFFF4F2F8);

  /// The tint behind an empty-state icon.
  static const Color surfaceTint = Color(0xFFF3F0F7);

  static const Color line      = Color(0xFFE6E3EC);

  /// 16.96:1. Not pure black — all five tab titles are #000000 today
  /// and nothing else in the app is.
  static const Color text      = Color(0xFF1B1B2B);

  /// 5.94:1.
  static const Color textMuted = Color(0xFF5E6470);

  /// 7.88:1 on the page; white on it is 7.88:1.
  static const Color brand     = Color(0xFF61457F);
  static const Color onBrand   = Color(0xFFFFFFFF);

  /// Inactive navigation icons. 6.0:1.
  static const Color iconInactive = Color(0xFF5B6470);

  /// Unread badges. 4.78:1 against white, white on it is 4.78:1.
  static const Color badge      = Color(0xFFD3335B);
  static const Color onBadge    = Color(0xFFFFFFFF);
}

// ======================================================================
// SHARED — type, spacing, shape, motion. The same on all three families.
// ======================================================================
//
// One scale for the whole app. Measured today: the intro screens use a 26px
// title and 17px body; How Wedlock works uses 19 and 14 for the same roles;
// and the five tab titles are 18, 22, 27, 28 and 21. Those are the reason
// the app reads as assembled rather than designed.
abstract final class WedlockText {
  static const TextStyle display = TextStyle(   // a screen title, one per screen
    fontSize: 28, height: 34/28, fontWeight: FontWeight.w700,
    leadingDistribution: TextLeadingDistribution.even);
  static const TextStyle title = TextStyle(     // section headings
    fontSize: 22, height: 28/22, fontWeight: FontWeight.w700,
    leadingDistribution: TextLeadingDistribution.even);
  static const TextStyle body = TextStyle(      // everything a member reads
    fontSize: 17, height: 26/17, fontWeight: FontWeight.w400,
    leadingDistribution: TextLeadingDistribution.even);
  static const TextStyle label = TextStyle(     // field labels, buttons
    fontSize: 15, height: 20/15, fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even);
  static const TextStyle caption = TextStyle(   // helper text, never anything
    fontSize: 13, height: 18/13, fontWeight: FontWeight.w400,  // that matters
    leadingDistribution: TextLeadingDistribution.even);
}

/// Multiples of 4, preferring 8.
abstract final class WedlockSpace {
  static const double xs = 4, sm = 8, md = 16, lg = 24, xl = 32, xxl = 48;

  /// The page gutter. The SAME value left and right. Measured today: cards
  /// on How Wedlock works sit 25px from the left and 20px from the right,
  /// and the Plans card 20/23.
  static const double gutter = 20;
}

abstract final class WedlockShape {
  static const double card = 16, button = 12, pill = 999;

  /// One height for every button. Measured: the intro and location screens
  /// use one height and the two Exclusive screens one about 14% taller.
  /// Read the intro Continue button's real number and put it here.
  static const double buttonHeight = 48;

  /// Every tab screen's header.
  static const double headerHeight = 64;
}

/// One duration and one curve for every push, sheet and fade.
abstract final class WedlockMotion {
  static const Duration fast   = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 220);
  static const Curve    curve  = Curves.easeOutCubic;
}

// ======================================================================
// The ThemeData for the light family — the five tabs, which is most of
// the app. The two dark families are applied per screen with the classes
// above, because they are flows rather than the whole app.
// ======================================================================
ThemeData wedlockTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    fontFamilyFallback: const <String>['Roboto'],
    colorScheme: const ColorScheme.light(
      surface: WedlockLight.page,
      primary: WedlockLight.brand,
      onPrimary: WedlockLight.onBrand,
      onSurface: WedlockLight.text,
    ),
    scaffoldBackgroundColor: WedlockLight.page,
    dividerColor: WedlockLight.line,
    textTheme: TextTheme(
      displaySmall: WedlockText.display.copyWith(color: WedlockLight.text),
      titleLarge:   WedlockText.title.copyWith(color: WedlockLight.text),
      bodyLarge:    WedlockText.body.copyWith(color: WedlockLight.text),
      labelLarge:   WedlockText.label.copyWith(color: WedlockLight.text),
      bodySmall:    WedlockText.caption.copyWith(color: WedlockLight.textMuted),
    ),
    cardTheme: CardThemeData(
      color: WedlockLight.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: WedlockLight.line),
        borderRadius: BorderRadius.circular(WedlockShape.card)),
      margin: EdgeInsets.zero,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: WedlockLight.brand,
        foregroundColor: WedlockLight.onBrand,
        minimumSize: const Size.fromHeight(WedlockShape.buttonHeight),
        textStyle: WedlockText.label,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WedlockShape.button)),
      ),
    ),
    // The spinner on Messages is #006770, a colour that appears nowhere else
    // in the app. It was never themed. This themes it.
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: WedlockLight.brand),
    pageTransitionsTheme: const PageTransitionsTheme(builders: <TargetPlatform, PageTransitionsBuilder>{
      TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      TargetPlatform.iOS:     CupertinoPageTransitionsBuilder(),
    }),
  );
}
