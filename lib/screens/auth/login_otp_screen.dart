// Login verification — kit section 25.
//
//   - Navy page with the How Wedlock works background (section 24), in the
//     onboarding family. On the old #007EB0 page even pure white only
//     reached 4.55:1, so the body, resend line and footer link all failed.
//   - Outlined boxes that fill with a white digit, so progress shows.
//   - The first box is focused on entry, so the keyboard comes up and the
//     empty third of the screen closes.
//   - The button has two clearly different states: inert until all six
//     digits are in, then the intro screens' filled button.
//   - The phone number is shown as "•••• 8984", which does not imply a
//     length.

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../resources/strings/app_strings.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_logo_row.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/auth_controller.dart';
import '../controllers/userType_Controller.dart';

class LoginOtpScreen extends StatefulWidget {
  const LoginOtpScreen({super.key});

  @override
  State<LoginOtpScreen> createState() => _LoginOtpScreenState();
}

class _LoginOtpScreenState extends State<LoginOtpScreen> {
  static const int _codeLength = 6;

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

  /// "*******8984" or "+61 4xx xxx 984" -> "•••• 8984".
  String _maskPhone(String masked) {
    final digits = masked.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 4) return masked;
    return '•••• ${digits.substring(digits.length - 4)}';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isExclusive =
          userTypeController.userType.value == "Exclusive";
      final Color accentColor =
          isExclusive ? AppColor.primaryColor : AppColor.secondaryColor;

      final defaultPinTheme = PinTheme(
        width: 48,
        height: 56,
        textStyle: TextStyle(
          fontSize: 24,
          color: accentColor,
          fontWeight: FontWeight.w700,
        ),
        decoration: BoxDecoration(
          color: AppColor.activeColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColor.whiteColor.withValues(alpha: 0.7),
            width: 1.5,
          ),
        ),
      );

      final focusedPinTheme = defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          color: AppColor.whiteColor,
          border: Border.all(color: AppColor.whiteColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColor.whiteColor.withValues(alpha: 0.35),
              blurRadius: 0,
              spreadRadius: 3,
            ),
          ],
        ),
      );

      return Scaffold(
        backgroundColor: accentColor,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: CustomLogoRow(showBackArrow: false),
              ),
              Expanded(
                // Centre the block in the space above the footer instead of
                // stacking it at the top (kit: 31% of the screen was empty).
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.loginVerification,
                            style: WedlockText.display.copyWith(
                              color: AppColor.whiteColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Obx(() => Text(
                                controller.maskedPhone.value.isNotEmpty
                                    ? "Enter the 6-digit code we sent to ${_maskPhone(controller.maskedPhone.value)}."
                                    : "Enter the 6-digit code we sent to your mobile.",
                                style: WedlockText.body.copyWith(
                                  color: AppColor.whiteColor
                                      .withValues(alpha: 0.92),
                                ),
                              )),
                          const SizedBox(height: 28),
                          Center(
                            child: Pinput(
                              length: _codeLength,
                              autofocus: true,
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
                          const SizedBox(height: 20),
                          Center(child: _resendLine()),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: Row(
                  children: [
                    SizedBox(
                      height: kWedlockButtonHeight,
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColor.whiteColor,
                          backgroundColor: Colors.transparent,
                          side: const BorderSide(
                            color: AppColor.whiteColor,
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              WedlockShape.button,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Back',
                          maxLines: 1,
                          style: kWedlockButtonLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: _verifyButton(accentColor)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 8.0, right: 8, top: 4, bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Not your account?",
                      style: WedlockText.body.copyWith(
                        fontSize: 15,
                        color: AppColor.whiteColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () => Get.back(),
                      child: Text(
                        AppStrings.backToLogin,
                        style: WedlockText.label.copyWith(
                          fontSize: 15,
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
        ),
      );
    });
  }

  Widget _resendLine() {
    if (!_canResend) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.access_time, color: AppColor.whiteColor, size: 16),
          const SizedBox(width: 6),
          Text(
            "Resend code in 00:${_secondsRemaining.toString().padLeft(2, '0')}",
            style: WedlockText.body.copyWith(
              fontSize: 15,
              color: AppColor.whiteColor,
            ),
          ),
        ],
      );
    }
    return Obx(() => Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Text(
              AppStrings.didNotGetCode,
              style: WedlockText.body.copyWith(
                fontSize: 15,
                color: AppColor.whiteColor,
              ),
            ),
            InkWell(
              onTap: controller.isLoginOtpLoading.value
                  ? null
                  : () async {
                      final bool sent = await controller.resendLoginOtp();
                      if (sent) _startCountdown();
                    },
              child: Text(
                AppStrings.clickToResend,
                style: WedlockText.label.copyWith(
                  fontSize: 15,
                  color: AppColor.whiteColor,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColor.whiteColor,
                ),
              ),
            ),
          ],
        ));
  }

  /// Inert until all six digits are in; then matches Login's Continue button.
  Widget _verifyButton(Color accentColor) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller.loginOtpController,
      builder: (context, value, _) => Obx(() {
        final bool loading = controller.isLoginOtpLoading.value;
        final bool complete = value.text.trim().length == _codeLength;
        return SizedBox(
          width: double.infinity,
          height: kWedlockButtonHeight,
          child: ElevatedButton(
            onPressed: complete && !loading
                ? () => controller
                    .verifyLoginOtp(controller.loginOtpController.text.trim())
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.activeColor,
              foregroundColor: accentColor,
              disabledBackgroundColor: Colors.white24,
              disabledForegroundColor: Colors.white70,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(WedlockShape.button),
              ),
            ),
            child: loading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: accentColor,
                    ),
                  )
                : Text(
                    AppStrings.verifyAndLogin,
                    style: WedlockText.label.copyWith(
                      color: complete ? accentColor : Colors.white70,
                    ),
                  ),
          ),
        );
      }),
    );
  }
}
