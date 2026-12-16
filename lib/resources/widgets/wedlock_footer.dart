// Wedlock — where the footer sits.
//
// back_button_row.dart fixes the buttons. This fixes their PLACEMENT, which
// is a separate problem and, measured across the screens, a worse one.
//
// Normalised to one screen size:
//
//   screen                 margins   width   height   gap below
//   ------------------------------------------------------------
//   Exclusive start         20/23      369      73          18
//   Excl. matchmaking       56/53      304      71          43
//   Criteria                19/18      375      66          62
//   Location details        78/22      312      64         127
//
// Those four carry the same footer — Back plus one button, nothing under it —
// so they are directly comparable, and no two of them agree on anything.
//
// The gap below the buttons is the worst of it: 18px on one screen and 127px
// on another. As a member moves through the flow the footer jumps up and down
// the screen. That is the thing that reads as unfinished, more than any
// single screen does on its own.
//
// The cause is structural. On some screens the footer is pinned to the bottom
// of the Scaffold. On others it is the last child of the scrolling content, so
// it lands wherever the content happens to end. Both look fine in isolation.
//
// Rule: the footer is never part of the scrolling content. The content
// scrolls; the footer does not move.

import 'package:flutter/material.dart';

/// The page gutter. One value, used on BOTH sides, on every screen.
/// Content above the footer uses the same number, so the buttons line up with
/// the fields, cards and text rather than floating inside them.
const double kWedlockGutter = 20;

/// Space between the buttons and the bottom of the safe area.
const double kWedlockFooterBottom = 20;

/// Space between the content above and the footer.
const double kWedlockFooterTop = 12;

/// Pins [child] to the bottom of the screen with the standard gutters.
/// Put it as the last child of the Scaffold's Column, never inside the
/// ListView or SingleChildScrollView above it.
class WedlockFooter extends StatelessWidget {
  const WedlockFooter({super.key, required this.child, this.above});

  /// Usually a WedlockFooterButtons.
  final Widget child;

  /// Anything that belongs above the buttons and below the content — the
  /// "4 of 5 confirmed" line, or "Already a member? Log in".
  final Widget? above;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          kWedlockGutter,
          kWedlockFooterTop,
          kWedlockGutter,
          kWedlockFooterBottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (above != null) ...<Widget>[
              above!,
              const SizedBox(height: 10),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The shape every screen with a footer should have
// ---------------------------------------------------------------------------
//
//   Scaffold(
//     backgroundColor: ...,
//     body: Column(
//       children: [
//         Expanded(                       // <- the content, and only the
//           child: ListView(              //    content, scrolls
//             padding: const EdgeInsets.symmetric(
//               horizontal: kWedlockGutter,
//             ),
//             children: [ ...fields, cards, text... ],
//           ),
//         ),
//         WedlockFooter(                  // <- outside the scroll, so it
//           child: WedlockFooterButtons(  //    never moves
//             primaryLabel: 'Continue',
//             onPrimary: _ready ? _next : null,
//           ),
//         ),
//       ],
//     ),
//   )
//
// Two details that are easy to get wrong:
//
//   The ListView and WedlockFooter use the same horizontal gutter, so the
//   buttons line up with the fields above them. On the location details
//   screen today the fields start at x25 and the buttons at x79, which is
//   what made the row look pushed to the right.
//
//   Do NOT wrap the whole Column in a SafeArea and also use SafeArea inside
//   WedlockFooter — the bottom inset gets counted twice and the gap grows.
//   Let WedlockFooter own the bottom inset and give the Scaffold
//   `SafeArea(bottom: false)` at the top if it needs one.
