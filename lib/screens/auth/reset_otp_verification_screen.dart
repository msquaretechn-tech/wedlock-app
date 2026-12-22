import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../utils/utils.dart';
import '../controllers/userType_Controller.dart';

/// Forgot-password code check. The code is 4 digits.
class ResetOtpVerificationScreen extends StatefulWidget {
  const ResetOtpVerificationScreen({super.key});

  @override
  State<ResetOtpVerificationScreen> createState() =>
      _ResetOtpVerificationScreenState();
}

class _ResetOtpVerificationScreenState
    extends State<ResetOtpVerificationScreen> {
  static const int _codeLength = 4;

  final AuthController controller = Get.put(AuthController());
  final UserTypeController userTypeController = Get.put(UserTypeController());
  final TextEditingController _pinController = TextEditingController();

  void _verify() {
    if (controller.isLoading.value) return;
    final String pin = _pinController.text.trim();
    if (pin.length != _codeLength) {
      Utils.snackBar("Warning", "Enter the $_codeLength-digit code");
      return;
    }
    controller.verifyOtpForForgotPassword(pin);
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return Obx((){
          final Color themeColor =
              userTypeController.userType.value == "Exclusive"
                  ? AppColor.primaryColor
                  : AppColor.secondaryColor;
          final defaultPinTheme = PinTheme(
            width: AppSizes.blockSizeHorizontal * 12,
            height: AppSizes.blockSizeHorizontal * 12,
            textStyle: TextStyle(
              fontSize: 20,
              color: themeColor,
              fontWeight: FontWeight.bold,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white),
            ),
          );
          return Scaffold(
              backgroundColor: themeColor,
              resizeToAvoidBottomInset: false,
              body: SafeArea(child: Column(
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
                              padding:  const EdgeInsets.all(10),
                              child: Text(
                                AppStrings.verificationCode,
                                style: getBoldStyle24(color: AppColor.whiteColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 10.0,
                                right: 10,
                              ),
                              child: Text(AppStrings.enterVarificationCode,
                                style:
                                getRegularStyle16(color: AppColor.whiteColor),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Pinput(
                            length: _codeLength,
                            controller: _pinController,
                            defaultPinTheme: defaultPinTheme,
                            focusedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                border: Border.all(
                                    color: WedlockPalette.blue900, width: 4),
                              ),
                            ),
                            submittedPinTheme: defaultPinTheme,
                            showCursor: true,
                            onCompleted: (_) => _verify(),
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
                                  controller.forgotPassword();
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
                              onPressed: _verify,
                              backgroundColor: AppColor.activeColor,
                              textColor: themeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )));
        });
  }
}
