// Wedlock — the intro screen background. Option B, painted rather than shipped.
//
// Nothing here is an image file. The light is three RadialGradients and the
// mark is splash_logo.png, which the app already bundles. That means the five
// backgrounds add nothing to the download, scale to any screen, and can be
// animated later if you ever want the light to drift.
//
// The mark moves across the five screens, so the sequence reads as one
// journey rather than five slides. Nobody notices it consciously; it is the
// reason the set feels designed.
//
// CONTRAST, CHECKED. Measured at the BRIGHTEST pixel under each text band,
// which is the worst case, over all five backgrounds:
//
//     screen    headline    body
//     ------------------------------
//       1        4.99:1    8.45:1
//       2        4.99:1   11.14:1
//       3        5.20:1   11.14:1
//       4        5.28:1    9.24:1
//       5        4.89:1   11.14:1
//
// AA needs 3:1 for the headline, which is large text, and 4.5:1 for the body.
// The worst case clears both. If anyone moves a bloom, measure again rather
// than assuming — the dark background is what fixed a 3.00:1 failure on the
// old white screens, and it would be easy to put that back by accident.

import 'package:flutter/material.dart';

class IntroBackground extends StatelessWidget {
  const IntroBackground({super.key, required this.screen, required this.child});

  /// "How Wedlock works" — the same treatment, re-aimed for a page that is
  /// full of content instead of nearly empty. See kHowWedlockWorks below.
  const IntroBackground.howWedlockWorks({super.key, required this.child})
      : screen = kHowWedlockWorks;

  /// Pass this as `screen` to get the How Wedlock works variant.
  static const int kHowWedlockWorks = 0;

  /// 1 to 5 for the intro screens, or kHowWedlockWorks.
  final int screen;
  final Widget child;

  static const Color _navy = Color(0xFF08202C);

  /// Where the mark sits on each screen: x and y as fractions of the screen,
  /// then its width as a multiple of the screen width.
  static const List<(double, double, double)> _marks = <(double, double, double)>[
    (0.74, 0.70, 1.55),   // screen 1 — low and right
    (0.18, 0.30, 1.75),   // screen 2 — high and left
    (0.86, 0.34, 1.45),   // screen 3 — high and right
    (0.26, 0.76, 1.65),   // screen 4 — low and left
    (0.52, 0.22, 1.95),   // screen 5 — high and centred, largest
  ];

  /// One bloom. The stops approximate a (1-d)^2.2 falloff, which is what
  /// stops it looking like a sticker stuck on the navy.
  static Widget _bloom(Alignment centre, double radius, Color colour, double strength) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: centre,
          radius: radius,
          colors: <Color>[
            colour.withValues(alpha: strength),
            colour.withValues(alpha: strength * 0.53),
            colour.withValues(alpha: strength * 0.22),
            colour.withValues(alpha: strength * 0.05),
            colour.withValues(alpha: 0),
          ],
          stops: const <double>[0.0, 0.25, 0.50, 0.75, 1.0],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (screen == kHowWedlockWorks) return _howWedlockWorks();

    final (double mx, double my, double mw) =
        _marks[(screen - 1).clamp(0, _marks.length - 1)];

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints c) {
        final double w = c.maxWidth, h = c.maxHeight;
        final double markW = w * mw;

        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            const ColoredBox(color: _navy),

            // The light. Three blooms, in this order.
            Positioned.fill(child: _bloom(
                const Alignment(0.72, -0.60), 1.05, const Color(0xFF1A769E), 0.55)),
            Positioned.fill(child: _bloom(
                const Alignment(-0.90, 0.24), 0.95, const Color(0xFF0C4662), 0.45)),
            Positioned.fill(child: _bloom(
                const Alignment(0.10, 1.04), 0.85, const Color(0xFF0A344A), 0.40)),

            // The mark. Bled off the edges on purpose — it is structure, not
            // decoration, and it should never read as a logo placed on the page.
            Positioned(
              left: w * mx - markW / 2,
              top: h * my - (markW * _markAspect) / 2,
              width: markW,
              child: Opacity(
                opacity: 0.10,
                child: Image.asset(
                  'assets/images/splash_logo.png',
                  fit: BoxFit.contain,
                  // Tint it towards the light rather than leaving it white,
                  // so it sits in the background instead of on top of it.
                  color: const Color(0xFF82D2F5),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
            ),

            child,
          ],
        );
      },
    );
  }

  // -------------------------------------------------------------------------
  // HOW WEDLOCK WORKS
  // -------------------------------------------------------------------------
  //
  // Same navy, same three blooms, same falloff. Two deliberate differences,
  // both forced by the content:
  //
  //   The bright zone moved to the top of the page. On the intro screens the
  //   page is nearly empty, so a bloom can sit anywhere. Here a card stack
  //   runs the full length, and a card has to stay clearly lighter than the
  //   page at every row it crosses. With the intro placement the left bloom
  //   passed straight through the plans table and the card fell to 1.07:1
  //   against the page behind it — the card stopped reading as a card. The
  //   blooms now peak behind the heading and fall away before the first card.
  //   Worst row measured on the final render: 1.47:1.
  //
  //   There is no mark. On the intro screens the mark is the visual interest
  //   and it bleeds off an edge. Here it has to share the page with a stack
  //   of cards, and anywhere it fits it reads as a large shape floating in
  //   the gaps — tested at 9%, 5.5% and 3%, and it was still the loudest
  //   thing in the lower half at every one. The navy and the cyan bloom
  //   carry the family on their own. Leaving the mark out also means nothing
  //   can collide with content at any scroll position or screen height.
  //
  // CONTRAST on the final render, worst case in every band:
  //   heading white on background        11.28:1
  //   subhead #C9DAE3 on background       7.19:1
  //   'You can change plan' #C9DAE3      11.28:1
  //   plans card vs page, worst row       1.47:1
  //   Exclusive purple card vs page       2.13:1
  //   card hairline vs page               2.43:1
  Widget _howWedlockWorks() {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        const ColoredBox(color: _navy),
        Positioned.fill(child: _bloom(
            const Alignment(0.76, -0.83), 1.00, const Color(0xFF1A769E), 0.44)),
        Positioned.fill(child: _bloom(
            const Alignment(-0.96, -0.40), 0.78, const Color(0xFF0E4E6C), 0.26)),
        Positioned.fill(child: _bloom(
            const Alignment(1.10, 0.84), 0.85, const Color(0xFF0C3E58), 0.34)),
        child,
      ],
    );
  }

  /// splash_logo.png is 674 x 370, and only the mark is wanted, not the
  /// wordmark underneath. If you crop the asset to the mark alone, update
  /// this. With the full file the wordmark lands off-canvas at these sizes.
  static const double _markAspect = 370 / 674;
}

// ---------------------------------------------------------------------------
// Using it
// ---------------------------------------------------------------------------
//
//   IntroBackground(
//     screen: 1,
//     child: SafeArea(
//       child: Column(children: [ ...the header, logo, copy, dots, button ]),
//     ),
//   )
//
// One asset note. splash_logo.png carries the mark AND the wordmark. At these
// scales the wordmark falls outside the screen, so it works as it is — but a
// cropped mark-only file is cleaner and smaller, and it makes the position
// numbers above mean what they say. Either is fine; crop it if you are
// touching the assets anyway.

// And for How Wedlock works:
//
//   IntroBackground.howWedlockWorks(
//     child: Column(children: [ ...heading, carousel, plans, Exclusive card ]),
//   )
//
// The page colour is already WedlockDark.page, so the ColoredBox underneath
// matches what the rest of the dark family expects. Scaffold's own
// backgroundColor should be set to Colors.transparent on this screen, or it
// paints over the blooms.
