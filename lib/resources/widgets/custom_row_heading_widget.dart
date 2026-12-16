import 'package:flutter/material.dart';
import '../../app/app_size_config.dart';

class CustomRowHeadingWidget extends StatelessWidget {
  final String labelText;
  final Widget? widget1;
  final Widget? widget2;
  final Color? labelColor;
  final double customSpacing1;
  final double customSpacing2;
  final VoidCallback? onTapWidget1;
  final VoidCallback? onTapWidget2;
  final double fontSize;

  const CustomRowHeadingWidget({
    super.key,
    required this.labelText,
    this.widget1,
    this.widget2,
    this.labelColor = Colors.black87,
    this.customSpacing1 = 0,
    this.customSpacing2 = 0,
    this.onTapWidget1,
    this.onTapWidget2,
    this.fontSize = 15,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSizes.blockSizeHorizontal * 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            labelText,
            style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: labelColor),
          ),
          SizedBox(width: customSpacing1),
          GestureDetector(onTap: onTapWidget1, child: widget1!),
          SizedBox(width: customSpacing2),
          GestureDetector(onTap: onTapWidget2, child: widget2)
        ],
      ),
    );
  }
}
