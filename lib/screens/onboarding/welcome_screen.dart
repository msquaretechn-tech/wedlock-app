import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../app/app_size_config.dart';
import '../../resources/widgets/wedlock_footer.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/userType_Controller.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController =
        Get.put(UserTypeController());
    userTypeController.loadUserType();
    return Obx((){
      final bool isExclusive = userTypeController.userType.value == "Exclusive";
      final Color pageColor =
          isExclusive ? WedlockExclusive.page : AppColor.secondaryColor;
      return Scaffold(
        backgroundColor: pageColor,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: kWedlockGutter),
                  children: [
                    SizedBox(height: AppSizes.blockSizeVertical * 14),
                    Text(
                      isExclusive
                          ? "Exclusive matchmaking"
                          : AppStrings.welcome,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text(
                        isExclusive
                            ? "A few questions, so a person can make introductions by hand. It takes about three minutes, and your details are only shared when you are both interested."
                            : AppStrings.congratulation,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              WedlockFooter(
                child: WedlockFooterButtons(
                  primaryLabel: 'Start',
                  surface: pageColor,
                  onSurface:
                      isExclusive ? WedlockExclusive.buttonLabel : pageColor,
                  onBack: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    } else {
                      Get.offNamed(RouteName.beforeWeStartScreen);
                    }
                  },
                  onPrimary: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.remove(PreferencesString.selectedAnswers);
                    Get.toNamed(RouteName.questionsScreen);
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
