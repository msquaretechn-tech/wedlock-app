// Wedlock — the photo upload box.
//
// Two faults in the current version, both on the format line:
//
//   no inner padding   the icon sits 152px from each edge, "Tap to upload a
//                      photo" sits 82px, and the format line sits 5px. Five
//                      pixels from a dashed border reads as touching it.
//
//   not centred        the line is too long, so it wraps, and "MB)" lands
//                      hard against the left edge with 319px to its right.
//
// Both are fixed here, and the copy is shortened so the line stops wrapping
// in the first place — the size it repeats is already stated above the box.

import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'dart:ui';

import 'package:flutter/material.dart';

class UploadBox extends StatelessWidget {
  const UploadBox({super.key, required this.onTap});

  final VoidCallback onTap;

  static const Color _page  = WedlockLight.brand;
  static const Color _text  = AppColor.whiteColor;
  static const Color _muted = WedlockPalette.purple100;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Tap to upload a photo. PNG, JPG, GIF, BMP or TIFF.',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: DottedBorderBox(
          child: Padding(
            // The box's own padding. Nothing inside can reach the border,
            // whatever the text ends up saying.
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 54, height: 54,
                  decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.cloud_upload_outlined,
                      size: 28, color: WedlockDark.buttonFill),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Tap to upload a photo',
                  textAlign: TextAlign.center,          // <- was missing
                  style: TextStyle(
                    fontSize: 16, height: 1.35,
                    fontWeight: FontWeight.w700, color: _text,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  // The size used to be repeated here. It is already stated
                  // above the box, and repeating it is what made this wrap.
                  'PNG, JPG, GIF, BMP or TIFF',
                  textAlign: TextAlign.center,          // <- was missing
                  style: TextStyle(
                    fontSize: 14, height: 1.35,
                    fontWeight: FontWeight.w400, color: _muted,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A dashed rounded rectangle. Flutter has no dashed border, so this paints
/// one rather than pulling in a package for it.
class DottedBorderBox extends StatelessWidget {
  const DottedBorderBox({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _DashPainter(),
        child: child,
      );
}

class _DashPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    const double dash = 7, gap = 5, r = 12;
    final Path path = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Offset.zero & size, const Radius.circular(r)));
    for (final PathMetric m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, (d + dash).clamp(0, m.length)), p);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// The line above the box
// ---------------------------------------------------------------------------
//
// It currently reads "Upload up to 3 photos (size 15 MB)", which does not say
// whether 15 MB is per photo or across all three — and the box said something
// slightly different again. Use one sentence, once:
//
//     'Upload up to 3 photos, 15 MB each.'
//
// And give the box the page's standard gutter. It currently sits 32px from
// the left edge and 23px from the right.
