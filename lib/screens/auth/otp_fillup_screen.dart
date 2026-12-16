import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../resources/strings/app_strings.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../controllers/userType_Controller.dart';

class OtpFillupScreen extends StatelessWidget {
  const OtpFillupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final UserTypeController userTypeController = Get.put(UserTypeController());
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


    return SafeArea(
        child: Obx((){
          return Scaffold(
              backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
              body: ListView(
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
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
                        child: Text(AppStrings.enterVarification,
                          style: getMediumStyle16(color: AppColor.whiteColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Pinput(
                      length: 4,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          border: Border.all(color: Colors.white),
                        ),
                      ),
                      submittedPinTheme: defaultPinTheme,
                      showCursor: true,
                      onCompleted: (pin) {}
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
                            Get.toNamed(RouteName.loginScreen);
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
                  const SizedBox(
                    height: 100,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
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
                          child: CustomButton(
                            label: AppStrings.verifyCode,
                            onPressed: () {
                              Get.toNamed(
                                  RouteName.OtpverificationSuccessScreen);
                            },
                            backgroundColor: AppColor.activeColor,
                            textColor: AppColor.secondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ));
        })
        );
  }
}
