import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';
import 'widgets/profile_detail_row.dart';

class EducationDetailsSection extends StatelessWidget {
  const EducationDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    final Color accent = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    return Obx(() {
      if (profileController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (profileController.errorMessage.isNotEmpty) {
        return Center(child: Text(profileController.errorMessage.value));
      }

      final d = profileController.userDetails.value.data?.first;

      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: ExpansionTile(
          initiallyExpanded: true,
          shape: const Border(),
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              AppStrings.educationAndFinancials,
              style: getMediumStyle(color: accent, fontSize: 16),
            ),
          ),
          children: [
            const Divider(thickness: 1),
            for (final (i, (label, value)) in [
              (AppStrings.qualification, d?.educationAndFinancial?.qualification),
              (AppStrings.occupations, d?.educationAndFinancial?.occupation),
              (AppStrings.workingStatus, d?.educationAndFinancial?.workingStatus),
              (AppStrings.incomes, d?.educationAndFinancial?.income),
            ].indexed)
              ProfileDetailRow(
                  label: label, value: value, accent: accent, tone: i % 5),
            const SizedBox(height: 10),
          ],
        ),
      );
    });
  }
}
