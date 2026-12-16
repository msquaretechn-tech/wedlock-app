import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/colors/app_color.dart';
import '../../screens/controllers/userType_Controller.dart';

class CircularPercentageIndicator extends StatelessWidget {
  final double percentage;

  const CircularPercentageIndicator({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 50,
          height: 50,
          child: CircularProgressIndicator(
            value: percentage / 100,
            strokeWidth: 5,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(userTypeController.userType.value == "Exclusive"
                ? AppColor.primaryColor
                : AppColor.secondaryColor),
          ),
        ),
        Text(
          '${percentage.toStringAsFixed(1)}%',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}