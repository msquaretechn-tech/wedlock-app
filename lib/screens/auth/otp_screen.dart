import 'dart:async';

import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button.dart';
import '../../screens/controllers/auth_controller.dart';
import '../../app/app_size_config.dart';
import '../../resources/style/style.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../utils/utils.dart';
import '../controllers/userType_Controller.dart';

/// Signup email verification. The code is 4 digits.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _codeLength = 4;
  static const int _resendSeconds = 60;

  final AuthController controller = Get.put(AuthController());
  final UserTypeController userTypeController = Get.put(UserTypeController());
  final TextEditingController _pinController = TextEditingController();

  Timer? _timer;
  int _secondsRemaining = _resendSeconds;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    // A code was just sent to reach this screen, so start on the countdown.
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = _resendSeconds;
      _canResend = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining > 1) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
        setState(() {
          _secondsRemaining = 0;
          _canResend = true;
        });
      }
    });
  }

  void _resend() {
    if (!_canResend) return;
    _pinController.clear();
    controller.sendOtp();
    _startCountdown();
  }

  /// The only route to the next screen is a successful server check inside
  /// [AuthController.verifyOtp]. The button must never navigate on its own.
  void _verify() {
    if (controller.isLoading.value) return;
    final String pin = _pinController.text.trim();
    if (pin.length != _codeLength) {
      Utils.snackBar("Warning", "Enter the $_codeLength-digit code");
      return;
    }
    controller.verifyOtp(pin);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final bool exclusive = userTypeController.userType.value == "Exclusive";
    final Color themeColor =
        exclusive ? AppColor.primaryColor : AppColor.secondaryColor;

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
                        child: Center(
                          child: _canResend
                              ? Wrap(
                                  alignment: WrapAlignment.center,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: [
                                    const Text(
                                      AppStrings.didNotGetCode,
                                      style: TextStyle(
                                          color: AppColor.whiteColor,
                                          fontSize: 14),
                                    ),
                                    InkWell(
                                      onTap: _resend,
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 4.0, vertical: 4.0),
                                        child: Text(
                                          AppStrings.clickToResend,
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: AppColor.whiteColor,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor:
                                                  AppColor.whiteColor),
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
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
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
  }
}
