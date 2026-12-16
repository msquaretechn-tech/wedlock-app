import 'package:flutter/material.dart';
import '../../theme/wedlock_theme.dart';

const double kWedlockButtonHeight = WedlockShape.buttonHeight;

const TextStyle kWedlockButtonLabel = TextStyle(
  fontSize: 16,
  height: 1.0,
  fontWeight: FontWeight.w600,
  leadingDistribution: TextLeadingDistribution.even,
);

class WedlockFooterButtons extends StatelessWidget {
  const WedlockFooterButtons({
    super.key,
    required this.primaryLabel,
    required this.onPrimary,
    this.backLabel = 'Back',
    this.onBack,
    this.surface = WedlockExclusive.page,
    this.onSurface = WedlockExclusive.buttonLabel,
  });

  final String primaryLabel;

  /// null disables the primary button.
  final VoidCallback? onPrimary;

  final String backLabel;

  /// Defaults to maybePop.
  final VoidCallback? onBack;

  /// The screen's background colour.
  final Color surface;

  /// The label colour on the white primary button.
  final Color onSurface;

  double _textWidth(String s, TextStyle style, double scale) {
    final tp = TextPainter(
      text: TextSpan(text: s, style: style),
      textDirection: TextDirection.ltr,
      textScaler: TextScaler.linear(scale),
    )..layout();
    return tp.width;
  }

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final TextStyle measuredStyle = DefaultTextStyle.of(
      context,
    ).style.merge(kWedlockButtonLabel);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints c) {
        const double gap = 12;
        const double primaryPad = 24 * 2 + 4;
        const double backPad = 20 * 2 + 4;

        final double primaryW =
            _textWidth(primaryLabel, measuredStyle, scale) + primaryPad;
        final double backW =
            _textWidth(backLabel, measuredStyle, scale) + backPad;

        final bool sideBySide = primaryW + backW + gap <= c.maxWidth;

        final Widget back = SizedBox(
          height: kWedlockButtonHeight,
          child: OutlinedButton(
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.transparent,
              side: const BorderSide(color: Colors.white, width: 1.5),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(WedlockShape.button),
              ),
            ),
            child: Text(backLabel, maxLines: 1, style: kWedlockButtonLabel),
          ),
        );

        final Widget primary = SizedBox(
          height: kWedlockButtonHeight,
          child: FilledButton(
            onPressed: onPrimary,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: onSurface,
              disabledBackgroundColor: Colors.white24,
              disabledForegroundColor: Colors.white60,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(WedlockShape.button),
              ),
            ),
            child: Text(primaryLabel, maxLines: 1, style: kWedlockButtonLabel),
          ),
        );

        if (sideBySide) {
          return Row(
            children: <Widget>[
              back,
              const SizedBox(width: gap),
              Expanded(child: primary),
            ],
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(width: double.infinity, child: primary),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity, child: back),
          ],
        );
      },
    );
  }
}
