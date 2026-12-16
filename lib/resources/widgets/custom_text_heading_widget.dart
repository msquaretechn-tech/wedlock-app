import 'package:flutter/material.dart';
import '../../resources/colors/app_color.dart';

class CustomTextHeadingWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;

  const CustomTextHeadingWidget({
    super.key,
    required this.text,
    this.fontSize = 18,
    this.color = AppColor.whiteColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8,top: 8),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
