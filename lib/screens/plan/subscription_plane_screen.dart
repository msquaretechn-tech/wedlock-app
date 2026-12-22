import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/strings/app_strings.dart';
import '../../screens/plan/premium_modal.dart';
import '../../screens/plan/standard_modal.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/wedlock_app_bar.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/plan_and_subscription_controller.dart';
import 'plan_term_text.dart';

class SubscriptionPlaneScreen extends StatelessWidget {
  const SubscriptionPlaneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PanAndSubscriptionController controller = Get.put(PanAndSubscriptionController());

    return SafeArea(
      child: Scaffold(
        backgroundColor: WedlockLight.page,
        appBar: const WedlockAppBar(title: 'Plans'),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).maybePop(),
              style: OutlinedButton.styleFrom(
                foregroundColor: WedlockDark.buttonFill,
                side: const BorderSide(color: WedlockDark.buttonFill, width: 1.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
              child: const Text(AppStrings.back),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(8.0),
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(() {
                const durations = ['1 Month', '3 Months', '6 Months', '12 Months'];
                final selectedIndex = controller.selectedDurationIndex.value
                    .clamp(0, durations.length - 1);
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColor.secondaryColor, width: 1),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      isExpanded: true,
                      value: selectedIndex,
                      icon: const Icon(
                        Icons.expand_more_rounded,
                        color: AppColor.secondaryColor,
                      ),
                      dropdownColor: Colors.white,
                      style: const TextStyle(
                        color: AppColor.blackColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      items: List.generate(durations.length, (index) {
                        return DropdownMenuItem<int>(
                          value: index,
                          child: Text(durations[index]),
                        );
                      }),
                      onChanged: (index) {
                        if (index != null) {
                          controller.togglePlan(index);
                        }
                      },
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 25),
            Obx(() {
              final filteredPlans = controller.getFilteredPlans();

              if (filteredPlans.isEmpty) {
                return const Center(child: Text('No subscription plans available.'));
              }

              // Display filtered plans
              return Column(
                children: filteredPlans.map((plan) {
                  bool isStandard = plan.planName == "Standard";
                  bool isExclusive = plan.planName == "Exclusive";

                  Color planColor = isStandard
                      ? Colors.white
                      : isExclusive
                          ? AppColor.primaryColor
                          : WedlockDark.buttonFill; // Premium: #0A6D9B, 5.72:1 white (kit 21)

                  Color borderColor = isStandard
                      ? AppColor.secondaryColor
                      : (isExclusive ? AppColor.primaryColor : WedlockDark.buttonFill);

                  Color iconColor = isStandard ? AppColor.secondaryColor : Colors.white;

                  String priceDisplay = isStandard ? "Free" : "A\$${plan.price!}";

                  return _buildPlanCard(
                    context,
                    title: plan.planName!,
                    price: priceDisplay,
                    frequency: isStandard ? "" : _getFrequencyText(plan.durationInMonths),
                    description: _getPlanDescription(plan),
                    backgroundColor: planColor,
                    borderColor: borderColor,
                    iconColor: iconColor,
                    onTap: () {
                      if (isStandard) {
                        showStandardModal(context);
                      } else {
                        showPremiumModal(context, plan);
                      }
                    },
                  );
                }).toList(),
              );
            }),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _getPlanDescription(dynamic plan) {
    String name = (plan.planName ?? '').toString().toLowerCase();
    if (name == "exclusive") {
      return "Introductions made by a person, and priority placement in searches. Entry is by criteria.";
    } else if (name == "premium") {
      return "See full profiles and photos, send connection requests and chat with your matches.";
    }
    return plan.description ?? AppStrings.upgradePlane;
  }

  String _getFrequencyText(int? months) => planTermText(months);

  Widget _buildPlanCard(
      BuildContext context, {
        required String title,
        required String price,
        required String frequency,
        required String description,
        required Color backgroundColor,
        required Color borderColor,
        required Color iconColor,
        required VoidCallback onTap,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
          color: backgroundColor,
        ),
        child: ListTile(
          title: Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 18,
                      color: backgroundColor == Colors.white
                          ? AppColor.secondaryColor
                          : AppColor.whiteColor,
                      fontWeight: FontWeight.bold),
                ),
                Text.rich(
                  TextSpan(
                    text: price,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: backgroundColor == Colors.white
                          ? AppColor.secondaryColor
                          : AppColor.whiteColor,
                    ),
                    children: [
                      TextSpan(
                        text: frequency,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  description,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    color: backgroundColor == Colors.white
                        ? AppColor.secondaryColor
                        : AppColor.whiteColor,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    AppStrings.clickToExpand,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: backgroundColor == Colors.white
                            ? AppColor.secondaryColor
                            : AppColor.whiteColor,
                        decoration: TextDecoration.underline,
                        decorationColor: backgroundColor == Colors.white
                            ? AppColor.secondaryColor
                            : AppColor.whiteColor),
                  ),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
