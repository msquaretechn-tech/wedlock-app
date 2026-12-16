import 'package:flutter/material.dart';

class CustomProfileChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final double borderRadius;
  final Color? labelColor;
  final FontWeight fontWeight;
  final double fontSize;

  /// Lines the label may use before it is cut with "…". Above 1 the chip
  /// grows in height to fit the wrapped text.
  final int maxLines;

  const CustomProfileChip({super.key,
    required this.label,
    required this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.height,
    this.width,
    this.borderRadius = 20.0,
    this.labelColor,
    this.fontWeight = FontWeight.w500,
    this.fontSize = 13.0,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: 10, vertical: maxLines > 1 ? 6 : 0),
        height: maxLines > 1 ? null : height,
        constraints: maxLines > 1 && height != null
            ? BoxConstraints(minHeight: height!)
            : null,
        alignment: maxLines > 1 ? Alignment.center : null,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
                textAlign: maxLines > 1 ? TextAlign.center : null,
                style: TextStyle(
                  letterSpacing: 0.1,
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  color: labelColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
