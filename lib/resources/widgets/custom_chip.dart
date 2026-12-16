import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';

import '../../screens/controllers/userType_Controller.dart';

class CustomChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const CustomChip({super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
        decoration: BoxDecoration(
          //color: isActive ? AppColor.secondaryColor : const Color(0XFFE6E8EC),

          color :isActive
              ? (userTypeController.userType == "Exclusive"
              ? AppColor.primaryColor
              : AppColor.secondaryColor)
              : WedlockPalette.chipIdle,

          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            softWrap: false,
            // The chip row is a fixed 45px tall; don't let it grow with the
            // system font size.
            textScaler: TextScaler.noScaling,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isActive ? Colors.white : WedlockPalette.navy900,
                letterSpacing: 0.2),
          ),
        ),
      ),
    );
  }
}
