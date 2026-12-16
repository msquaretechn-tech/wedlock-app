import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/fonts/app_fonts.dart';

class CheckBoxController extends GetxController {
  var isChecked = false.obs;
  var selectedOptionIAm = ''.obs;
  var selectedOptionLookingFor = ''.obs;
}

class ExclusiveCheckBoxController extends GetxController {
  var isChecked = false.obs;
  var selectedOptionIAm = ''.obs;
  var selectedOptionLookingFor = ''.obs;
}


class ExclusiveCheckWidget extends StatelessWidget {
  final String heading;
  final double fontSize;
  final String content;
  final double contentFontSize;
  final bool isChecked;
  final VoidCallback onToggle;

  const ExclusiveCheckWidget({
    Key? key,
    required this.heading,
    this.fontSize = 14,
    this.content = " ",
    this.contentFontSize = 11,
    required this.isChecked,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: isChecked ? AppColor.primaryColor : WedlockPalette.gray300,
                  width: 2.0,
                ),
                borderRadius: BorderRadius.circular(5),
                color: isChecked ? AppColor.primaryColor : Colors.white,
              ),
              child: isChecked
                  ? const Icon(
                Icons.check,
                size: 16.0,
                color: AppColor.whiteColor,
              )
                  : const SizedBox(
                width: 16.0,
                height: 16.0,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 0, left: 10),
                  child: Text(
                    heading,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 8),
                  child: Text(
                    content,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: FontConstants.fontFamilyProxima,
                      fontSize: contentFontSize,
                      fontWeight: FontWeight.normal,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
