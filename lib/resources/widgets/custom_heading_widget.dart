import 'package:flutter/material.dart';
import '../../resources/colors/app_color.dart';

class CustomHeadingtWidget extends StatelessWidget {
  final String text;
  final double fontSize;

  const CustomHeadingtWidget({
    super.key,
    required this.text,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        text,
        style: TextStyle(
          color: AppColor.whiteColor,
          fontSize: fontSize,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }
}
