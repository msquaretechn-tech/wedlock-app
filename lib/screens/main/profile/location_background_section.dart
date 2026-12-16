import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../utils/time_format.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';
import 'widgets/profile_detail_row.dart';

class LocationBackgroundSection extends StatelessWidget {
  const LocationBackgroundSection({super.key});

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
              AppStrings.locationBackground,
              style: getMediumStyle(color: accent, fontSize: 16),
            ),
          ),
          children: [
            const Divider(thickness: 1),
            for (final (i, (label, value)) in [
              (AppStrings.country, d?.locationBackground?.country),
              (AppStrings.state, d?.locationBackground?.state),
              (AppStrings.currentLocation, d?.locationBackground?.currentLocation),
              (AppStrings.cityOfResidence, d?.locationBackground?.cityOfResidence),
              (AppStrings.nationality, d?.locationBackground?.nationality),
              (AppStrings.cityzenship, d?.locationBackground?.citizenShip),
              (AppStrings.residencyVisaStatus, d?.locationBackground?.residencyVisaStatus),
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
