import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/app_size_config.dart';
import '../../resources/assets/image_assets.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/strings/app_strings.dart';
import '../../resources/widgets/custom_button.dart';
import '../../resources/widgets/custom_date_picker.dart';
import '../../utils/utils.dart';
import '../controllers/userType_Controller.dart';
import 'widgets/in_app_webview_screen.dart';

class BeforeWeStartScreen extends StatefulWidget {
  const BeforeWeStartScreen({super.key});

  @override
  State<BeforeWeStartScreen> createState() => _BeforeWeStartScreenState();
}

class _BeforeWeStartScreenState extends State<BeforeWeStartScreen> {
  final TextEditingController _ddController = TextEditingController();
  final TextEditingController _mmController = TextEditingController();
  final TextEditingController _yyyyController = TextEditingController();

  final FocusNode _ddFocus = FocusNode();
  final FocusNode _mmFocus = FocusNode();
  final FocusNode _yyyyFocus = FocusNode();

  final RxBool _is18AndTermsAgreed = false.obs;
  final RxBool _isSensitiveConsentAgreed = false.obs;
  final RxBool _isEmailOffersAgreed = false.obs;
  final RxBool _isAdvertisingAgreed = false.obs;

  @override
  void dispose() {
    _ddController.dispose();
    _mmController.dispose();
    _yyyyController.dispose();
    _ddFocus.dispose();
    _mmFocus.dispose();
    _yyyyFocus.dispose();
    super.dispose();
  }

  Future<void> _openWebView(String url, String title) async {
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.inAppBrowserView,
      );
      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      Get.to(
        () => InAppWebViewScreen(url: url, title: title),
        transition: Transition.cupertino,
      );
    }
  }

  void _handleContinue() async {
    final ddText = _ddController.text.trim();
    final mmText = _mmController.text.trim();
    final yyyyText = _yyyyController.text.trim();

    if (ddText.isEmpty || mmText.isEmpty || yyyyText.isEmpty) {
      Utils.snackBar("Required", "Please enter your complete date of birth.");
      return;
    }

    final int? day = int.tryParse(ddText);
    final int? month = int.tryParse(mmText);
    final int? year = int.tryParse(yyyyText);

    if (day == null || month == null || year == null ||
        day < 1 || day > 31 || month < 1 || month > 12 || year < 1920 || year > DateTime.now().year) {
      Utils.snackBar("Invalid Date", "Please enter a valid date of birth.");
      return;
    }

    DateTime birthDate;
    try {
      birthDate = DateTime(year, month, day);
    } catch (_) {
      Utils.snackBar("Invalid Date", "Please enter a valid date of birth.");
      return;
    }

    // Check age >= 18
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month || (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }

    if (age < 18) {
      Utils.snackBar("Age Restriction", "Wedlock is for adults. You must be 18 or over to create a profile.");
      return;
    }

    if (!_is18AndTermsAgreed.value) {
      Utils.snackBar("Consent Required", "Please confirm that you are 18 or over and agree to the Terms and Conditions and Privacy Policy.");
      return;
    }

    if (!_isSensitiveConsentAgreed.value) {
      Utils.snackBar("Consent Required", "Please tick the box so we can use these details to suggest matches.");
      return;
    }

    // Save DOB and consent in SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final formattedDob = "${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/$year";
    await prefs.setString(PreferencesString.dob, formattedDob);
    await prefs.setString('dob_day', ddText);
    await prefs.setString('dob_month', mmText);
    await prefs.setString('dob_year', yyyyText);

    // Carry the date of birth into the "Other details" form so the member
    // isn't asked twice. Also updates it if they came back and changed it.
    if (Get.isRegistered<DatePickerController>()) {
      Get.find<DatePickerController>().setSelectedDate(
          "$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}");
    }
    await prefs.setBool('email_offers_consent', _isEmailOffersAgreed.value);
    await prefs.setBool('advertising_consent', _isAdvertisingAgreed.value);

    // Proceed to Welcome screen (both normal and exclusive)
    Get.toNamed(RouteName.welcomeScreen);
  }

  @override
  void initState() {
    super.initState();
    Get.put(UserTypeController()).loadUserType();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Obx(() {
      final Color bgColor = userTypeController.userType.value == "Exclusive"
          ? AppColor.primaryColor
          : AppColor.secondaryColor;

      return Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: Column(
            children: [
              // Header Row with centered logo
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Center(
                  child: Image.asset(
                    ImageAssets.splashLogo,
                    width: 140,
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Scrollable Content
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    const SizedBox(height: 10),

                    // Title
                    const Center(
                      child: Text(
                        "Before we start",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Subtitle
                    Center(
                      child: Text(
                        "Wedlock is for adults. You must be 18 or over to create a profile.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.95),
                          height: 1.35,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Card 1: Date of birth
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.35),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Date of birth",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _buildDobInput(
                                controller: _ddController,
                                focusNode: _ddFocus,
                                nextFocus: _mmFocus,
                                hintText: "DD",
                                maxLength: 2,
                                width: 70,
                              ),
                              const SizedBox(width: 12),
                              _buildDobInput(
                                controller: _mmController,
                                focusNode: _mmFocus,
                                nextFocus: _yyyyFocus,
                                hintText: "MM",
                                maxLength: 2,
                                width: 70,
                              ),
                              const SizedBox(width: 12),
                              _buildDobInput(
                                controller: _yyyyController,
                                focusNode: _yyyyFocus,
                                nextFocus: null,
                                hintText: "YYYY",
                                maxLength: 4,
                                width: 95,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Card 2: What we collect and why
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: userTypeController.userType.value == "Exclusive"
                            ? Colors.white.withOpacity(0.08)
                            : WedlockPalette.blue800,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.35),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "What we collect and why",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Wedlock Global Services (Australia) Pty Ltd (ABN 36 679 422 738) collects the information you give us here so we can create your profile and suggest matches. We cannot provide the service without it.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.92),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Some of the questions ask about your religion, community, ethnicity, nationality and the gender of the people you would like to meet. Australian privacy law treats this as sensitive information, so we only collect it with your consent, and you can skip any question marked optional.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.92),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "We share your information with the service providers who host our platform, send our messages and process our payments. We do not sell your information to anyone.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.92),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.92),
                                height: 1.4,
                              ),
                              children: [
                                const TextSpan(text: "Our "),
                                TextSpan(
                                  text: "Privacy Policy",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    color: Colors.white,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => _openWebView(
                                      "https://wedlock.com.au/privacy-policy",
                                      "Privacy Policy",
                                    ),
                                ),
                                const TextSpan(
                                  text: " explains how to see the information we hold about you, correct it, delete it, or make a complaint.",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Checkbox 1
                    Obx(() => _buildCheckboxTile(
                      value: _is18AndTermsAgreed.value,
                      onChanged: (val) => _is18AndTermsAgreed.value = val ?? false,
                      child: Text.rich(
                        TextSpan(
                          style: _kConsentLabelStyle,
                          children: [
                            const TextSpan(text: "I am 18 or over, and I agree to the "),
                            TextSpan(
                              text: "Terms and Conditions",
                              style: _kConsentLinkStyle,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => _openWebView(
                                  "https://wedlock.com.au/terms-conditions",
                                  "Terms and Conditions",
                                ),
                            ),
                            const TextSpan(text: " and the "),
                            TextSpan(
                              text: "Privacy Policy",
                              style: _kConsentLinkStyle,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => _openWebView(
                                  "https://wedlock.com.au/privacy-policy",
                                  "Privacy Policy",
                                ),
                            ),
                            const TextSpan(text: "."),
                          ],
                        ),
                      ),
                    )),

                    const SizedBox(height: 8),

                    // Checkbox 2
                    Obx(() => _buildCheckboxTile(
                      value: _isSensitiveConsentAgreed.value,
                      onChanged: (val) => _isSensitiveConsentAgreed.value = val ?? false,
                      child: const Text(
                        "I consent to Wedlock collecting the sensitive information described above so it can suggest matches for me.",
                        style: _kConsentLabelStyle,
                      ),
                    )),

                    const SizedBox(height: 8),

                    // Checkbox 3
                    Obx(() => _buildCheckboxTile(
                      value: _isEmailOffersAgreed.value,
                      onChanged: (val) => _isEmailOffersAgreed.value = val ?? false,
                      child: const Text(
                        "Send me match suggestions, tips and occasional offers by email. I can unsubscribe at any time.",
                        style: _kConsentLabelStyle,
                      ),
                    )),

                    const SizedBox(height: 8),

                    // Checkbox 4
                    Obx(() => _buildCheckboxTile(
                      value: _isAdvertisingAgreed.value,
                      onChanged: (val) => _isAdvertisingAgreed.value = val ?? false,
                      child: const Text(
                        "Wedlock may use my profile photo and story in its own advertising. I can withdraw this at any time.",
                        style: _kConsentLabelStyle,
                      ),
                    )),

                    const SizedBox(height: 25),

                    // Back & Continue Buttons
                    Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              height: 48,
                              label: AppStrings.back,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              onPressed: () => Navigator.of(context).pop(),
                              backgroundColor: Colors.transparent,
                              textColor: Colors.white,
                              borderColor: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CustomButton(
                              height: 48,
                              label: AppStrings.continuee,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              onPressed: _handleContinue,
                              backgroundColor:
                                  WedlockPalette.white90,
                              textColor: bgColor,
                            ),
                          ),
                        ],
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

  Widget _buildDobInput({
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required String hintText,
    required int maxLength,
    required double width,
  }) {
    return Container(
      width: width,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: maxLength,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
          color: AppColor.blackColor,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          counterText: "",
          hintText: hintText,
          hintStyle: const TextStyle(
            color: WedlockPalette.hint,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onChanged: (value) {
          if (value.length == maxLength && nextFocus != null) {
            nextFocus.requestFocus();
          }
        },
      ),
    );
  }

  // Kit section 13: one label style for all four rows, 15 / 1.40.
  static const TextStyle _kConsentLabelStyle = TextStyle(
    fontSize: 15.0,
    color: Colors.white,
    height: 1.40,
  );

  static final TextStyle _kConsentLinkStyle = _kConsentLabelStyle.copyWith(
    fontWeight: FontWeight.w700,
    decoration: TextDecoration.underline,
    decorationColor: Colors.white,
  );

  Widget _buildCheckboxTile({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required Widget child,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        HapticFeedback.selectionClick();
        onChanged(!value);
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: value,
                  onChanged: onChanged,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: const BorderSide(color: Colors.white, width: 2),
                  activeColor: Colors.white,
                  checkColor: AppColor.secondaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
