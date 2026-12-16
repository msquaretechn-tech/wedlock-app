import 'package:flutter/material.dart';
import '../../resources/fonts/app_fonts.dart';
import '../../app/app_size_config.dart';

class CustomRowWidget extends StatelessWidget {
  final String labelText;
  final Widget? widget;
  final Color? labelColor;
  final double customSpacing;

  const CustomRowWidget({
    super.key,
    required this.labelText,
    this.widget,
    this.labelColor = const Color.fromARGB(255, 71, 100, 120),
    this.customSpacing = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(left: AppSizes.blockSizeHorizontal * 2, right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            labelText,
            style: TextStyle(
                fontFamily: FontConstants.fontFamilyProxima,
                fontSize: 15,
                color: labelColor,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(width: customSpacing > 0 ? customSpacing : 12),
          if (widget != null) Flexible(child: widget!)
        ],
      ),
    );
  }
}
