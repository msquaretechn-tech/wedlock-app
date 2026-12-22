import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/screens/controllers/userType_Controller.dart';
import '../../resources/assets/image_assets.dart';
import '../../resources/colors/app_color.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/navigation_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /* SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColor.whiteColor,
      statusBarIconBrightness: Brightness.light,
    ));*/

    final NavigationController navigationController = Get.put(
      NavigationController(),
    );
    navigationController.checkAndNavigate();
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Obx(() {
      return Scaffold(
        backgroundColor: userTypeController.userType == "Exclusive"
            ? AppColor.primaryColor
            : WedlockDark.page,
        body: Center(
          child: Container(
            width: 200,
            height: 200,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(ImageAssets.splashLogo),
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
        ),
      );
    });
  }
}
