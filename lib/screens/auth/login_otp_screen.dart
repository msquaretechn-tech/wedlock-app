import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../resources/strings/app_strings.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../controllers/auth_controller.dart';
import '../controllers/userType_Controller.dart';

class LoginOtpScreen extends StatefulWidget {
  const LoginOtpScreen({super.key});

  @override
  State<LoginOtpScreen> createState() => _LoginOtpScreenState();
}

class _LoginOtpScreenState extends State<LoginOtpScreen> {
  final AuthController controller = Get.put(AuthController());
  final UserTypeController userTypeController = Get.put(UserTypeController());

  Timer? _timer;
  int _secondsRemaining = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    setState(() {
      _secondsRemaining = 60;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final themeColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    final defaultPinTheme = PinTheme(
      width: 48,
      height: 56,
      textStyle: TextStyle(
        fontSize: 22,
        color: themeColor,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(
          color: WedlockPalette.blue900,
          width: 2.5,
        ),
      ),
    );

    return SafeArea(
      child: Obx(() {
        final currentThemeColor = userTypeController.userType.value == "Exclusive"
            ? AppColor.primaryColor
            : AppColor.secondaryColor;

        return Scaffold(
          backgroundColor: currentThemeColor,
          resizeToAvoidBottomInset: true,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                              size: 20,
                            ),
                            onPressed: () {
                              Get.back();
                            },
                          ),
                          const Expanded(child: CustomLogoRow(showBackArrow: false)),
                          const SizedBox(width: 40),
                        ],
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical * 2),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          AppStrings.loginVerification,
                          style: getBoldStyle24(color: AppColor.whiteColor),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          controller.maskedPhone.value.isNotEmpty
                              ? "We have sent a 6-digit verification code to ${controller.maskedPhone.value}. Enter the code below to sign in."
                              : "We have sent a 6-digit verification code to your registered mobile number. Enter the code below to sign in.",
                          style: getRegularStyle16(color: AppColor.whiteColor),
                        ),
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical * 4),
                      Center(
                        child: Pinput(
                          length: 6,
                          controller: controller.loginOtpController,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          submittedPinTheme: defaultPinTheme,
                          showCursor: true,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          onCompleted: (pin) {
                            controller.verifyLoginOtp(pin);
                          },
                        ),
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical * 3),
                      Center(
                        child: _canResend
                            ? Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  const Text(
                                    AppStrings.didNotGetCode,
                                    style: TextStyle(
                                      color: AppColor.whiteColor,
                                      fontSize: 15,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: controller.isLoginOtpLoading.value
                                        ? null
                                        : () async {
                                            bool sent = await controller
                                                .resendLoginOtp();
                                            if (sent) {
                                              _startCountdown();
                                            }
                                          },
                                    child: const Text(
                                      AppStrings.clickToResend,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.whiteColor,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColor.whiteColor,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.access_time,
                                    color: AppColor.activeColor,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Resend code in 00:${_secondsRemaining.toString().padLeft(2, '0')}",
                                    style: const TextStyle(
                                      color: AppColor.activeColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      SizedBox(height: AppSizes.blockSizeVertical * 2),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Obx(
                  () => CustomButton(
                    width: AppSizes.blockSizeHorizontal * 88,
                    label: controller.isLoginOtpLoading.value
                        ? AppStrings.verifying
                        : AppStrings.verifyAndLogin,
                    onPressed: () {
                      controller.verifyLoginOtp(
                          controller.loginOtpController.text.trim());
                    },
                    isLoading: controller.isLoginOtpLoading.value,
                    backgroundColor: AppColor.activeColor,
                    textColor: currentThemeColor,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 8.0, right: 8, top: 4, bottom: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Not your account?",
                      style:
                          TextStyle(color: AppColor.whiteColor, fontSize: 15),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: const Text(
                        AppStrings.backToLogin,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColor.whiteColor,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
