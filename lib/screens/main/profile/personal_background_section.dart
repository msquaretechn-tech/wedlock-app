import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/fonts/app_fonts.dart';
import '../../../resources/style/style.dart';
import '../../../resources/widgets/custom_profile_chip.dart';
import '../../controllers/matched_profile_controller.dart';
import '../../controllers/userType_Controller.dart';

class PersonalBackgroundSection extends StatelessWidget {
  const PersonalBackgroundSection({super.key});

  @override
  Widget build(BuildContext context) {
    final MatchedProfileController profileController =
        Get.put(MatchedProfileController());
    final UserTypeController userTypeController = Get.put(UserTypeController());

    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;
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
                  "Personal Background",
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
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconHeight,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          const Text("Hight",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      const SizedBox(width: 50),
                      CustomProfileChip(
                        height: 30,
                        label: userDetails
                                .data?.first.personalBackground?.height ??
                            '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.blue25,
                        borderColor: WedlockPalette.blue25,
                        borderRadius: 30,
                        labelColor: AppColor.primaryColor,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconHeight,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          const Text("Weight",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      const SizedBox(width: 50),
                      CustomProfileChip(
                        height: 30,
                        label: userDetails
                                .data?.first.personalBackground?.weight ??
                            '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.blue25,
                        borderColor: WedlockPalette.blue25,
                        borderRadius: 30,
                        labelColor: AppColor.primaryColor,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconHeight,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          const Text("Body type",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      const SizedBox(width: 50),
                      CustomProfileChip(
                        height: 30,
                        label: userDetails
                                .data?.first.personalBackground?.bodyType ??
                            '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.blue25,
                        borderColor: WedlockPalette.blue25,
                        borderRadius: 30,
                        labelColor: AppColor.primaryColor,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconLanguage,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Text("Language",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      CustomProfileChip(
                        height: 30,
                        label: userDetails
                                .data?.first.personalBackground?.language ??
                            '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.pink50,
                        borderColor: WedlockPalette.pink50,
                        borderRadius: 30,
                        labelColor: WedlockPalette.pink500,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconSmoking,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Text("Smoking habits",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      CustomProfileChip(
                        height: 30,
                        onTap: () {
                          // Handle tap
                        },
                        label: userDetails.data?.first.personalBackground
                                ?.smokingHabbit ??
                            '',
                        backgroundColor: WedlockPalette.green50,
                        borderColor: WedlockPalette.green50,
                        borderRadius: 30,
                        labelColor: WedlockPalette.green600,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconDrinking,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Text("Drinking habits",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      CustomProfileChip(
                        height: 30,
                        label: userDetails.data?.first.personalBackground
                                ?.drinkingHabbit ??
                            '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.chipIdle,
                        borderColor: WedlockPalette.chipIdle,
                        borderRadius: 30,
                        labelColor: WedlockPalette.navy900,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageAssets.iconHeight,
                            colorFilter: ColorFilter.mode(
                              editColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          const Text("Diet",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  fontFamily: FontConstants.fontFamilyProxima,
                                  color: Color.fromARGB(255, 71, 100, 120))),
                        ],
                      ),
                      const SizedBox(width: 50),
                      CustomProfileChip(
                        height: 30,
                        label:
                            userDetails.data?.first.personalBackground?.diet ??
                                '',
                        onTap: () {
                          // Handle tap
                        },
                        backgroundColor: WedlockPalette.chipIdle,
                        borderColor: WedlockPalette.chipIdle,
                        borderRadius: 30,
                        labelColor: WedlockPalette.navy900,
                        fontSize: 12,
                      ),
                    ],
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
