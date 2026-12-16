import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/colors/app_color.dart';
import '../screens/controllers/userType_Controller.dart';

class Utils {
  static void snackBar(String title, String message) {
    final bool isExclusive = Get.isRegistered<UserTypeController>() &&
        Get.find<UserTypeController>().userType.value == "Exclusive";

    Get.snackbar(
      backgroundColor:
          isExclusive ? AppColor.primaryColor : AppColor.secondaryColor,
      borderColor: Colors.white.withValues(alpha: 0.35),
      borderWidth: 1,
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      icon: const Icon(Icons.info_outline, color: Colors.white, size: 30),
      title,
      message,
    );
  }

  static String capitalize(String? text) {
    if (text == null || text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  static String truncateText(String text, int maxLength) {
    return (text.length <= maxLength)
        ? text
        : '${text.substring(0, maxLength)}...';
  }
}