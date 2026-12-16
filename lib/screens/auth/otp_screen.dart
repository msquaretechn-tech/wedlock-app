import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_button.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../controllers/userType_Controller.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final defaultPinTheme = PinTheme(
      width: AppSizes.blockSizeHorizontal * 22,
      height: AppSizes.blockSizeHorizontal * 22,
      textStyle: const TextStyle(
        fontSize: 20,
        color: AppColor.secondaryColor,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white),
      ),
    );

    final AuthController controller = Get.put(AuthController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    return SafeArea(
        child: Scaffold(
            backgroundColor:userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
    resizeToAvoidBottomInset: false,
            body: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomLogoRow(showBackArrow: false),
                          const SizedBox(
                            height: 20,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              AppStrings.otpCodeVarification,
                              style: getBoldStyle24(color: AppColor.whiteColor),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 10.0,
                              right: 10,
                            ),
                            child: Text(AppStrings.weHaveSendCode,
                              style:
                                  getRegularStyle16(color: AppColor.whiteColor),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: AppSizes.blockSizeVertical * 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: Pinput(
                          length: 4,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: defaultPinTheme.copyWith(
                            decoration: defaultPinTheme.decoration!.copyWith(
                              border: Border.all(
                                  color: WedlockPalette.blue900, width: 4),
                            ),
                          ),
                          submittedPinTheme: defaultPinTheme,
                          showCursor: true,
                          onCompleted: (pin) {
                            controller.verifyOtp(pin);
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 12.0),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            const Text(
                              AppStrings.didNotGetCode,
                              style: TextStyle(
                                  color: AppColor.whiteColor, fontSize: 14),
                            ),
                            InkWell(
                              onTap: () {
                                controller.sendOtp();
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 4.0, vertical: 4.0),
                                child: Text(
                                  AppStrings.clickToResend,
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColor.whiteColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColor.whiteColor),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, right: 16.0, bottom: 30),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.back,
                          onPressed: () {
                            Get.back();
                          },
                          backgroundColor: Colors.transparent,
                          textColor: AppColor.whiteColor,
                          borderColor: AppColor.whiteColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(
                          () => CustomButton(
                            label: controller.isLoading.value
                                ? AppStrings.verifying
                                : AppStrings.verifyCode,
                            onPressed: () {
                              Get.toNamed(RouteName.setPasswordScreen);
                            },
                            backgroundColor: AppColor.activeColor,
                            textColor: AppColor.secondaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )));
  }
}
