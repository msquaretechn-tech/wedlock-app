import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_profile_chip.dart';
import '../../../resources/widgets/custom_row_widget.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';

class FamilyDetailsSection extends StatelessWidget {
  const FamilyDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    AppSizes().init(context);

    return Obx(() {
      if (profileController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (profileController.errorMessage.isNotEmpty) {
        return Center(child: Text(profileController.errorMessage.value));
      }

      final userDetails = profileController.userDetails.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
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
                  AppStrings.familyDetails,
                  style: getMediumStyle(
                    color: editColor,
                    fontSize: 16,
                  ),
                ),
              ),
              children: [
                const Divider(
                  thickness: 1,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, top: 8, bottom: 8),
                  child: CustomRowWidget(
                    labelText: AppStrings.fatherOccupation,
                    widget: CustomProfileChip(
                      height: 30,
                      label: userDetails
                              .data?.first.familyDetails?.fatherOccupation ??
                          '',
                      onTap: () {
                        // Handle tap
                      },
                      backgroundColor: WedlockPalette.blue25,
                      borderColor: WedlockPalette.blue25,
                      borderRadius: 30,
                      labelColor: AppColor.primaryColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomRowWidget(
                    labelText: AppStrings.motherOccupation,
                    widget: CustomProfileChip(
                      height: 30,
                      label: userDetails
                              .data?.first.familyDetails?.motherOccupation ??
                          '',
                      onTap: () {
                        // Handle tap
                      },
                      backgroundColor: WedlockPalette.gray25,
                      borderColor: WedlockPalette.gray25,
                      borderRadius: 30,
                      labelColor: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomRowWidget(
                    labelText: AppStrings.nosOfSiblings,
                    widget: CustomProfileChip(
                      height: 30,
                      label: userDetails
                              .data?.first.familyDetails?.numberOfSiblings ??
                          '',
                      onTap: () {
                        // Handle tap
                      },
                      backgroundColor: WedlockPalette.cream,
                      borderColor: WedlockPalette.cream,
                      borderRadius: 30,
                      labelColor: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomRowWidget(
                    labelText: AppStrings.livingWithFamily,
                    customSpacing: AppSizes.blockSizeHorizontal * 24,
                    widget: CustomProfileChip(
                      height: 30,
                      label: userDetails
                              .data?.first.familyDetails?.livingWithFamily ??
                          '',
                      onTap: () {
                        // Handle tap
                      },
                      backgroundColor: WedlockPalette.lavender50,
                      borderColor: WedlockPalette.lavender50,
                      borderRadius: 30,
                      labelColor: AppColor.secondaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      );
    });
  }
}
