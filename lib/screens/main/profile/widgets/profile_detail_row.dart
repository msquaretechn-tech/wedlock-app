import 'package:flutter/material.dart';

import '../../../../app/models/my_details_model.dart' show cleanProfileValue;
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/colors/wedlock_palette.dart';
import '../../../../resources/fonts/app_fonts.dart';

/// One "label …… value" line in a profile section, drawn the same way
/// as the Personal Background rows: the label, and the
/// value in a coloured pill on the right.
class ProfileDetailRow extends StatelessWidget {
  final String label;
  final String? value;

  /// Plan colour (purple for Exclusive, blue otherwise), used by one pill tone.
  final Color accent;

  /// Which pill colour to use; see [_tones]. Wraps around.
  final int tone;

  const ProfileDetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.accent,
    this.tone = 0,
  });

  /// Pill colours already used across the Profile screen, in the order the
  /// sections use them.
  List<(Color, Color)> get _tones => [
        (WedlockPalette.blue25, AppColor.primaryColor),
        (WedlockPalette.gray25, Colors.black),
        (WedlockPalette.cream, Colors.black),
        (WedlockPalette.lavender50, accent),
        (WedlockPalette.lavender50, Colors.green),
      ];

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _tones[tone % _tones.length];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: FontConstants.fontFamilyProxima,
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 71, 100, 120),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // The pill hugs its text, like the Personal Background chips, and
          // only wraps once it reaches about half the screen.
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.5,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                cleanProfileValue(value) ?? 'Not Specified',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  letterSpacing: 0.1,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: fg,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
