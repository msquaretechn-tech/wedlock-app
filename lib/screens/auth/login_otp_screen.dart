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
import '../../resources/widgets/custom_logo_row.dart';
import '../../resources/widgets/intro_background.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/auth_controller.dart';

class LoginOtpScreen extends StatefulWidget {
  const LoginOtpScreen({super.key});

  @override
  State<LoginOtpScreen> createState() => _LoginOtpScreenState();
}

class _LoginOtpScreenState extends State<LoginOtpScreen> {
  static const int _codeLength = 6;

  // Box colours from kit section 25.
  static const Color _fieldFill = Color(0x1FFFFFFF); // 12% white
  static const Color _fieldBorder = Color(0x61FFFFFF); // 38% white, 4.27:1
  static const Color _disabledFill = Color(0x17FFFFFF); // 9% white
  static const Color _disabledLabel = Color(0xFF6E8794);

  final AuthController controller = Get.put(AuthController());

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
    final defaultPinTheme = PinTheme(
      width: 48,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 24,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: _fieldFill,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _fieldBorder, width: 1.5),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: WedlockDark.accent, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: WedlockDark.accent.withValues(alpha: 0.22),
            blurRadius: 0,
            spreadRadius: 3,
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: true,
      body: IntroBackground.howWedlockWorks(
        child: SafeArea(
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
                              color: WedlockDark.text,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Obx(() => Text(
                                controller.maskedPhone.value.isNotEmpty
                                    ? "Enter the 6-digit code we sent to ${_maskPhone(controller.maskedPhone.value)}."
                                    : "Enter the 6-digit code we sent to your mobile.",
                                style: WedlockText.body.copyWith(
                                  color: WedlockDark.textMuted,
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
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.transparent,
                          side: const BorderSide(
                            color: Colors.white,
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
                    Expanded(child: _verifyButton()),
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
                        color: WedlockDark.textMuted,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () => Get.back(),
                      child: Text(
                        AppStrings.backToLogin,
                        style: WedlockText.label.copyWith(
                          fontSize: 15,
                          color: WedlockDark.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resendLine() {
    if (!_canResend) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.access_time, color: WedlockDark.textMuted, size: 16),
          const SizedBox(width: 6),
          Text(
            "Resend code in 00:${_secondsRemaining.toString().padLeft(2, '0')}",
            style: WedlockText.body.copyWith(
              fontSize: 15,
              color: WedlockDark.textMuted,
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
                color: WedlockDark.textMuted,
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
                  color: WedlockDark.accent,
                ),
              ),
            ),
          ],
        ));
  }

  /// Inert until all six digits are in; then the intro screens' button.
  Widget _verifyButton() {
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
              backgroundColor: WedlockDark.buttonFill,
              foregroundColor: WedlockDark.buttonLabel,
              disabledBackgroundColor: _disabledFill,
              disabledForegroundColor: _disabledLabel,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(WedlockShape.button),
              ),
            ),
            child: loading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    AppStrings.verifyAndLogin,
                    style: WedlockText.label.copyWith(
                      color: complete ? WedlockDark.buttonLabel : _disabledLabel,
                    ),
                  ),
          ),
        );
      }),
    );
  }
}
