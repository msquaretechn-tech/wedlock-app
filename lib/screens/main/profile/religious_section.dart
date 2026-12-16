import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../utils/time_format.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';
import 'widgets/profile_detail_row.dart';

class ReligiousSection extends StatelessWidget {
  const ReligiousSection({super.key});

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());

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
              AppStrings.religiousBackground,
              style: getMediumStyle(color: accent, fontSize: 16),
            ),
          ),
          children: [
            const Divider(thickness: 1),
            for (final (i, (label, value)) in [
              (AppStrings.religion, d?.religiousBackground?.religion),
              (AppStrings.subCommunity, d?.religiousBackground?.subCommunity),
              (AppStrings.community, d?.religiousBackground?.community),
              (AppStrings.gothra, d?.religiousBackground?.gothra),
              (AppStrings.timeOfBirthLabel, toTime24(d?.religiousBackground?.timeOfBirth)),
              (AppStrings.dateOfBirthLabel, d?.religiousBackground?.dateOfBirth?.split(RegExp(r'[ T]')).first),
              (AppStrings.placeOfBirthLabel, d?.religiousBackground?.placeOfBirth),
              (AppStrings.motherTongue, d?.religiousBackground?.motherTongue),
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
