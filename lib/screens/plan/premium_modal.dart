import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button.dart';
import '../controllers/my_details_controller.dart';
import 'payment/iap_service.dart';
import 'exclusive_eligibility_sheet.dart';
import 'plan_term_text.dart';
import '../../theme/wedlock_theme.dart';

bool _isEligibleForExclusiveUpgrade() {
  if (!Get.isRegistered<MyDetailsController>()) return true;
  final details = Get.find<MyDetailsController>().myDetails.value;
  final data = (details.data != null && details.data!.isNotEmpty)
      ? details.data!.first
      : null;
  if (data == null) return true;

  // Age check: 18+ for everyone (Australian Marriage Act 1961 s11)
  final ageStr = (data.basicLifestye?.age ?? '').trim();
  final age = int.tryParse(ageStr);
  if (age != null && age < 18) {
    return false;
  }

  return true;
}

void showPremiumModal(BuildContext context, dynamic plan) {
  AppSizes().init(context);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        backgroundColor: (plan.planName == "Exclusive")
            ? AppColor.primaryColor
            : WedlockDark.buttonFill,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.78,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    plan.planName,
                    style: const TextStyle(
                      fontSize: 20,
                      color: AppColor.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(
                      Icons.clear,
                      color: AppColor.whiteColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  text: "A\$${plan.price}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: AppColor.whiteColor,
                  ),
                  children: <InlineSpan>[
                    TextSpan(
                      text: planTermText(plan.durationInMonths),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                                ...List.generate(plan.featureList.length, (
                                index,
                              ) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 8.0,
                                        right: 10,
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.rectangle,
                                          borderRadius: BorderRadius.circular(
                                            50.0,
                                          ),
                                          color: AppColor.whiteColor,
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          size: 20.0,
                                          color: AppColor.secondaryColor,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                          left: 4,
                                        ),
                                        child: Text(
                                          plan.featureList[index] ?? "",
                                          style: const TextStyle(
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.bold,
                                            color: AppColor.whiteColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                              for (final line in const [
                                "Email confirmed at sign-up",
                                "Mobile number confirmed by one-time code",
                                "Password plus one-time code at log-in",
                              ])
                                if (!plan.featureList.contains(line))
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                          right: 10,
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.rectangle,
                                            borderRadius: BorderRadius.circular(
                                              50.0,
                                            ),
                                            color: AppColor.whiteColor,
                                          ),
                                          child: const Icon(
                                            Icons.check,
                                            size: 20.0,
                                            color: AppColor.secondaryColor,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8.0,
                                            left: 4,
                                          ),
                                          child: Text(
                                            line,
                                            style: const TextStyle(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.whiteColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              CustomButton(
                label: "Get Started",
                onPressed: () async {
                  if (plan.planName == "Exclusive" &&
                      !_isEligibleForExclusiveUpgrade()) {
                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        title: const Text(
                          'Not Eligible',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                          ),
                        ),
                        content: const Text(
                          'You must meet all the eligibility criteria to qualify for an Exclusive Profile on Wedlock.',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(dialogContext).pop(),
                            child: const Text(
                              'OK',
                              style: TextStyle(color: AppColor.primaryColor),
                            ),
                          ),
                        ],
                      ),
                    );
                    return;
                  }
                  if (plan.planName == "Exclusive") {
                    // Every Exclusive purchase (new, upgrade or renewal)
                    // must pass the eligibility checklist first.
                    final ExclusiveEligibilityResult result =
                        await showExclusiveEligibilitySheet(context);
                    if (!context.mounted) return;
                    if (result == ExclusiveEligibilityResult.back) return;
                    if (result == ExclusiveEligibilityResult.cancel) {
                      Navigator.of(context).pop();
                      return;
                    }
                  }
                  Navigator.of(context).pop();
                  await IapService.instance.buy(plan);
                },
                textColor: (plan.planName == "Exclusive")
                    ? AppColor.primaryColor
                    : WedlockDark.buttonFill,
                backgroundColor: AppColor.whiteColor,
                borderColor: AppColor.whiteColor,
                width: double.infinity,
                height: 48,
              ),
              const SizedBox(height: 8),
              const Text(
                'Fixed-term plan. Does not auto-renew.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 4),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                children: [
                  TextButton(
                    onPressed: () => IapService.instance.restore(),
                    child: const Text(
                      'Restore Purchases',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => launchUrl(
                      Uri.parse(IapService.termsUrl),
                      mode: LaunchMode.inAppBrowserView,
                    ),
                    child: const Text(
                      'Terms of Use',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => launchUrl(
                      Uri.parse(IapService.privacyUrl),
                      mode: LaunchMode.inAppBrowserView,
                    ),
                    child: const Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
